class SdkCli < Formula
  desc "CLI tools for installing and managing BioCatch SDK packages"
  homepage "https://github.com/biocatchltd/sdk-cli"
  url "https://github.com/biocatchltd/sdk-cli/archive/1.0.0.tar.gz"
  sha256 "5fd19fd6aeaa6c9cacd32cc98a5fa9f32e43ccbd343a8bd80807ea64ba9bf59e"
  license "MIT"

  depends_on "node"

  def install
    # Build the project first
    system "npm", "install"
    system "npm", "run", "build"
    
    # Create a package tarball and install it
    system "npm", "pack"
    tarball = Dir["*.tgz"].first
    system "npm", "install", "-g", "--prefix", libexec, tarball
    
    # The bin wrappers will be in libexec/bin
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "BioCatch", shell_output("#{bin}/install-biocatch-sdk --help")
  end
end
