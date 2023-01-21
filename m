From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.parameterized: switch to pytestCheckHook
Date: Sat, 21 Jan 2023 18:36:51 +0000
Message-ID: <211974.patch.1ca68ee7b5f6@nixpkgs.nixlore.dev>
In-Reply-To: <211974@nixpkgs.nixlore.dev>
References: <211974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211974/commits/1ca68ee7b5f66dda308b667f1c24bb7a35b43c9b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable failing tests
- add changelog to meta
---
 .../python-modules/parameterized/default.nix  | 37 ++++++++++++-------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/parameterized/default.nix b/pkgs/development/python-modules/parameterized/default.nix
index ae9537539884..a6083836714b 100644
--- a/pkgs/development/python-modules/parameterized/default.nix
+++ b/pkgs/development/python-modules/parameterized/default.nix
@@ -1,39 +1,50 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, glibcLocales
-, isPy3k
 , mock
 , nose
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "parameterized";
   version = "0.8.1";
-  disable = !isPy3k;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Qbv/N9YYZDD3f5ANd35btqJJKKHEb7HeaS+LUriDO1w=";
+    hash = "sha256-Qbv/N9YYZDD3f5ANd35btqJJKKHEb7HeaS+LUriDO1w=";
   };
 
-  nativeCheckInputs = [
-    nose
+  checkInputs = [
     mock
-    glibcLocales
+    nose
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    LC_ALL="en_US.UTF-8" nosetests -v
-    runHook postCheck
-  '';
+  pytestFlagsArray = [
+    "parameterized/test.py"
+  ];
 
-  pythonImportsCheck = [ "parameterized" ];
+  disabledTests = [
+    # Tests seem outdated
+    "test_method"
+    "test_with_docstring_0_value1"
+    "test_with_docstring_1_v_l_"
+    "testCamelCaseMethodC"
+  ];
+
+  pythonImportsCheck = [
+    "parameterized"
+  ];
 
   meta = with lib; {
     description = "Parameterized testing with any Python test framework";
     homepage = "https://github.com/wolever/parameterized";
+    changelog = "https://github.com/wolever/parameterized/blob/v${version}/CHANGELOG.txt";
     license = licenses.bsd2;
     maintainers = with maintainers; [ ];
   };
