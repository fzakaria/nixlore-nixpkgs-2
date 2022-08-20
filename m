From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyisbn: remove unused input
Date: Sat, 20 Aug 2022 08:47:16 +0000
Message-ID: <187566.patch.ec62674cb06b@nixpkgs.nixlore.dev>
In-Reply-To: <187566@nixpkgs.nixlore.dev>
References: <187566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187566/commits/ec62674cb06b8c37b94acc56b4a7e7e847c33da5
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyisbn/default.nix          | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyisbn/default.nix b/pkgs/development/python-modules/pyisbn/default.nix
index 7e2be12fd259..e14dadcfe1a7 100644
--- a/pkgs/development/python-modules/pyisbn/default.nix
+++ b/pkgs/development/python-modules/pyisbn/default.nix
@@ -1,10 +1,9 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
 , hypothesis
 , pythonOlder
 , pytestCheckHook
-, lib
-, pytest
 }:
 
 buildPythonPackage rec {
@@ -24,14 +23,19 @@ buildPythonPackage rec {
       --replace "--cov pyisbn --cov-report term-missing --no-cov-on-fail" ""
   '';
 
-  checkInputs = [ pytestCheckHook hypothesis ];
+  checkInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "pyisbn" ];
+  pythonImportsCheck = [
+    "pyisbn"
+  ];
 
   meta = with lib; {
-    license = licenses.gpl3Plus;
-    homepage = "https://github.com/JNRowe/pyisbn";
     description = "Python module for working with 10- and 13-digit ISBNs";
+    homepage = "https://github.com/JNRowe/pyisbn";
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ eigengrau ];
   };
 }
