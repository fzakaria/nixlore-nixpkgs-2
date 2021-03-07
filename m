From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/81] pythonPackages.nbconvert: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:40 +0000
Message-ID: <115303.patch.e18cbcdb5bdb@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/e18cbcdb5bdb746de08d2372eea0828d6591dc43
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbconvert/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index 42a393f4b03c..bb633e602d4e 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -47,14 +47,13 @@ buildPythonPackage rec {
     HOME=$(mktemp -d)
   '';
 
-  pytestFlagsArray = [
-    "--ignore=nbconvert/preprocessors/tests/test_execute.py"
+  disabledTestPaths = [
+    "nbconvert/preprocessors/tests/test_execute.py"
     # can't resolve template paths within sandbox
-    "--ignore=nbconvert/tests/base.py"
-    "--ignore=nbconvert/tests/test_nbconvertapp.py"
+    "nbconvert/tests/base.py"
+    "nbconvert/tests/test_nbconvertapp.py"
   ];
 
-
   disabledTests = [
     "test_export"
     "test_webpdf_without_chromium"
