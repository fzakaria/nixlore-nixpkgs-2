From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/81] pythonPackages.xmlschema: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:14:08 +0000
Message-ID: <115303.patch.e7de206bf1e0@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/e7de206bf1e032a2be2b80590816a15c0021a9f7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmlschema/default.nix      | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
index e31054e74c13..ffbd3acbc4c7 100644
--- a/pkgs/development/python-modules/xmlschema/default.nix
+++ b/pkgs/development/python-modules/xmlschema/default.nix
@@ -1,12 +1,12 @@
 { lib, buildPythonPackage, fetchFromGitHub
 , elementpath
 , lxml
-, pytest
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
-  version = "1.4.1";
   pname = "xmlschema";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "sissaschool";
@@ -17,23 +17,28 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ elementpath ];
 
-  checkInputs = [ lxml pytest ];
+  checkInputs = [ lxml pytestCheckHook ];
 
   postPatch = ''
     substituteInPlace setup.py \
       --replace "elementpath~=2.0.0" "elementpath~=2.0"
   '';
 
+  pytestFlagsArray = [ "tests" ];
+
   # Ignore broken fixtures, and tests for files which don't exist.
   # For darwin, we need to explicity say we can't reach network
-  checkPhase = ''
-    pytest tests \
-      --ignore=tests/test_factory.py \
-      --ignore=tests/test_schemas.py \
-      --ignore=tests/test_memory.py \
-      --ignore=tests/test_validation.py \
-      -k 'not element_tree_import_script and not export_remote'
-  '';
+  disabledTestPaths = [
+    "tests/test_factory.py"
+    "tests/test_schemas.py"
+    "tests/test_memory.py"
+    "tests/test_validation.py"
+  ];
+
+  disabledTests = [
+    "element_tree_import_script"
+    "export_remote"
+  ];
 
   meta = with lib; {
     description = "XML Schema validator and data conversion library for Python";
