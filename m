From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.codecov: enable tests
Date: Wed, 25 Aug 2021 07:25:31 +0000
Message-ID: <135640.patch.5a877797cac5@nixpkgs.nixlore.dev>
In-Reply-To: <135640@nixpkgs.nixlore.dev>
References: <135640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135640/commits/5a877797cac56da66cb828ad444ecb788e43cbd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/codecov/default.nix        | 36 ++++++++++++-------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/codecov/default.nix b/pkgs/development/python-modules/codecov/default.nix
index 3b7ca324fd2c..20c80872fd0f 100644
--- a/pkgs/development/python-modules/codecov/default.nix
+++ b/pkgs/development/python-modules/codecov/default.nix
@@ -1,18 +1,22 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, requests
 , coverage
-, unittest2
+, ddt
+, fetchFromGitHub
+, mock
+, pytestCheckHook
+, requests
 }:
 
 buildPythonPackage rec {
   pname = "codecov";
   version = "2.1.12";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-oNpGu1AlQm2ola+Qk43vjuEtN/y8u7wVttxkz368UcE=";
+  src = fetchFromGitHub {
+    owner = "codecov";
+    repo = "codecov-python";
+    rev = "v${version}";
+    sha256 = "0bdk1cp3hxydpx9knqfv88ywwzw7yqhywi0inxjd6x53qh75prqy";
   };
 
   propagatedBuildInputs = [
@@ -20,14 +24,22 @@ buildPythonPackage rec {
     coverage
   ];
 
-  checkInputs = [ unittest2 ];
+  checkInputs = [
+    ddt
+    mock
+    pytestCheckHook
+  ];
 
-  postPatch = ''
-    sed -i 's/, "argparse"//' setup.py
-  '';
+  pytestFlagsArray = [ "tests/test.py" ];
+
+  disabledTests = [
+    # No git repo available and network
+    "test_bowerrc_none"
+    "test_prefix"
+    "test_send"
+  ];
 
-  # No tests in archive
-  doCheck = false;
+  pythonImportsCheck = [ "codecov" ];
 
   meta = with lib; {
     description = "Python report uploader for Codecov";
