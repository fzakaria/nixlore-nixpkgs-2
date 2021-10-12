From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-gvm: 21.10.0 -> 21.10.0
Date: Tue, 12 Oct 2021 08:49:43 +0000
Message-ID: <141347.patch.db3dea9b26a1@nixpkgs.nixlore.dev>
In-Reply-To: <141347@nixpkgs.nixlore.dev>
References: <141347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141347/commits/db3dea9b26a10473943b00e2051792ade361679b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-gvm/default.nix     | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
index 27b85215e655..5f3ff50d1a8d 100644
--- a/pkgs/development/python-modules/python-gvm/default.nix
+++ b/pkgs/development/python-modules/python-gvm/default.nix
@@ -1,19 +1,18 @@
 { lib
 , stdenv
 , buildPythonPackage
+, defusedxml
 , fetchFromGitHub
-, fetchpatch
+, lxml
+, paramiko
 , poetry-core
 , pytestCheckHook
 , pythonOlder
-, paramiko
-, lxml
-, defusedxml
 }:
 
 buildPythonPackage rec {
   pname = "python-gvm";
-  version = "21.6.0";
+  version = "21.10.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +21,7 @@ buildPythonPackage rec {
     owner = "greenbone";
     repo = pname;
     rev = "v${version}";
-    sha256 = "070qpj2y7834i50lhkkbv93s77j91js06zs1bpbmplppiraxqmyz";
+    sha256 = "sha256-6cNoeuB9449HB2/41VjazpSAGvaHmBjG/hqmBKX5FEA=";
   };
 
   nativeBuildInputs = [
@@ -30,24 +29,15 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    paramiko
-    lxml
     defusedxml
+    lxml
+    paramiko
   ];
 
   checkInputs = [
     pytestCheckHook
   ];
 
-  patches = [
-    # Switch to poetry-core, https://github.com/greenbone/python-gvm/pull/552
-    (fetchpatch {
-      name = "switch-to-poetry-core.patch";
-      url = "https://github.com/greenbone/python-gvm/commit/e48afa614ba9cf69d9b22ce1a4642c625acbaa06.patch";
-      sha256 = "0f5wfdymp5dcjk1xb7ynsf0g6idjg2ifwgggp4agic5nkh1k1inl";
-    })
-  ];
-
   disabledTests = [
     # No running SSH available
     "test_connect_error"
@@ -55,7 +45,9 @@ buildPythonPackage rec {
     "test_feed_xml_error"
   ];
 
-  pythonImportsCheck = [ "gvm" ];
+  pythonImportsCheck = [
+    "gvm"
+  ];
 
   meta = with lib; {
     description = "Collection of APIs that help with remote controlling a Greenbone Security Manager";
