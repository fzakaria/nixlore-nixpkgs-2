From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cocotb: make tests actually run
Date: Sat, 17 Sep 2022 19:52:31 +0000
Message-ID: <191701.patch.6165ee3d3598@nixpkgs.nixlore.dev>
In-Reply-To: <191701@nixpkgs.nixlore.dev>
References: <191701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191701/commits/6165ee3d3598c85f27ca81f5e61ad719c227e9b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cocotb/default.nix         | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index 2de6a853c667..688fc7c367bc 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , setuptools
 , setuptools-scm
 , cocotb-bus
@@ -14,13 +14,12 @@ buildPythonPackage rec {
   pname = "cocotb";
   version = "1.7.1";
 
-  # - we need to use the tarball from PyPi
-  #   or the full git checkout (with .git)
-  # - using fetchFromGitHub will cause a build failure,
-  #   because it does not include required metadata
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-HzkLtkaNcOBKzr65/wW1S+Qsu7u7O9bHXR7Ao2y5fiM=";
+  # pypi source doesn't include tests
+  src = fetchFromGitHub {
+    owner = "cocotb";
+    repo = "cocotb";
+    rev = "v${version}";
+    sha256 = "sha256-wACgT5r0YmSYvLhTsuFhTcJqeCtGGLifOmr7/Lz2Vug=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -52,11 +51,13 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [ cocotb-bus pytestCheckHook swig verilog ];
-
-  checkPhase = ''
+  preCheck = ''
     export PATH=$out/bin:$PATH
+    mv cocotb cocotb.hidden
   '';
 
+  pythonImportsCheck = [ "cocotb" ];
+
   meta = with lib; {
     description = "Coroutine based cosimulation library for writing VHDL and Verilog testbenches in Python";
     homepage = "https://github.com/cocotb/cocotb";
