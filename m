From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/81] pythonPackages.graspologic: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:20 +0000
Message-ID: <115303.patch.41f6bc70f7a0@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/41f6bc70f7a0d69e554b3618a9849e861ab15117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graspologic/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
index b4e8803784b5..64d0c60660de 100644
--- a/pkgs/development/python-modules/graspologic/default.nix
+++ b/pkgs/development/python-modules/graspologic/default.nix
@@ -16,7 +16,6 @@
 buildPythonPackage rec {
   pname = "graspologic";
   version = "0.3";
-
   disabled = isPy27;
 
   src = fetchFromGitHub {
@@ -37,7 +36,12 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [ pytestCheckHook pytestcov ];
-  pytestFlagsArray = [ "tests" "--ignore=docs" "--ignore=tests/test_sklearn.py" ];
+
+  disabledTestPaths = [
+    "docs"
+    "tests/test_sklearn.py"
+  ];
+
   disabledTests = [ "gridplot_outputs" ];
 
   meta = with lib; {
