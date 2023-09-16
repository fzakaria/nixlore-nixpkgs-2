From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.asttokens: 2.2.1 -> 2.4.0
Date: Sat, 16 Sep 2023 17:30:57 +0000
Message-ID: <255510.patch.fb39f029dd54@nixpkgs.nixlore.dev>
In-Reply-To: <255510@nixpkgs.nixlore.dev>
References: <255510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255510/commits/fb39f029dd546c133afd68f27f5efd0710066f75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asttokens/default.nix      | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/asttokens/default.nix b/pkgs/development/python-modules/asttokens/default.nix
index 89c959293df3..0f71f582886c 100644
--- a/pkgs/development/python-modules/asttokens/default.nix
+++ b/pkgs/development/python-modules/asttokens/default.nix
@@ -1,20 +1,23 @@
 { lib
-, fetchPypi
+, astroid
 , buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pythonOlder
 , setuptools-scm
 , six
-, astroid
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "asttokens";
-  version = "2.2.1";
+  version = "2.4.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RiIRCypvMLd+FHOv+ql+cRvC8H0/EISEIP8YmO2+lPM=";
+    hash = "sha256-LgFxuZGyyVmsxsSTGASSNoRKXaHWW6JnLEiAwciUg04=";
   };
 
   nativeBuildInputs = [
@@ -35,16 +38,13 @@ buildPythonPackage rec {
     "test_slices"
   ];
 
-  disabledTestPaths = [
-    # incompatible with astroid 2.11.0, pins <= 2.5.3
-    "tests/test_astroid.py"
+  pythonImportsCheck = [
+    "asttokens"
   ];
 
-  pythonImportsCheck = [ "asttokens" ];
-
   meta = with lib; {
-    homepage = "https://github.com/gristlabs/asttokens";
     description = "Annotate Python AST trees with source text and token information";
+    homepage = "https://github.com/gristlabs/asttokens";
     license = licenses.asl20;
     maintainers = with maintainers; [ leenaars ];
   };
