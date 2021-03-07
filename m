From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/81] pythonPackages.isort: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:28 +0000
Message-ID: <115303.patch.29ff6774ec0f@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/29ff6774ec0f2b743f00e17e5874042e29b05594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isort/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index bc11697339e8..e773cea31eb5 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -6,8 +6,7 @@
 , pytestCheckHook
 }:
 
-let
-in buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "isort";
   version = "5.6.4";
   format = "pyproject";
@@ -45,9 +44,9 @@ in buildPythonPackage rec {
     export PATH=$PATH:$out/bin
   '';
 
-  pytestFlagsArray = [
-    "--ignore=tests/integration/" # pulls in 10 other packages
-    "--ignore=tests/unit/profiles/test_black.py" # causes infinite recursion to include black
+  disabledTestPaths = [
+    "tests/integration/" # pulls in 10 other packages
+    "tests/unit/profiles/test_black.py" # causes infinite recursion to include black
   ];
 
   disabledTests = [
