From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/81] pythonPackages.pipx: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:45 +0000
Message-ID: <115303.patch.d94beecb9283@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/d94beecb928396b533a2cd8026213779ce8b3248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipx/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 34a7bc6b31a1..57098b8a3702 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -13,7 +13,6 @@
 buildPythonPackage rec {
   pname = "pipx";
   version = "0.16.1.0";
-
   disabled = pythonOlder "3.6";
 
   # no tests in the pypi tarball, so we directly fetch from github
@@ -40,7 +39,7 @@ buildPythonPackage rec {
   '';
 
   # disable tests, which require internet connection
-  pytestFlagsArray = [ "--ignore=tests/test_install_all_packages.py" ];
+  disabledTestPaths = [ "tests/test_install_all_packages.py" ];
   disabledTests = [
     "install"
     "inject"
@@ -57,8 +56,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description =
-      "Install and Run Python Applications in Isolated Environments";
+    description = "Install and Run Python Applications in Isolated Environments";
     homepage = "https://github.com/pipxproject/pipx";
     license = licenses.mit;
     maintainers = with maintainers; [ yevhenshymotiuk ];
