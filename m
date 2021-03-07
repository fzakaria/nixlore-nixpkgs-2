From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/81] pythonPackages.hyppo: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:24 +0000
Message-ID: <115303.patch.1289960129d1@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/1289960129d1df8b27068d1b4d6dab7adca883fa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyppo/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyppo/default.nix b/pkgs/development/python-modules/hyppo/default.nix
index 5b2869e10d19..263444d513b9 100644
--- a/pkgs/development/python-modules/hyppo/default.nix
+++ b/pkgs/development/python-modules/hyppo/default.nix
@@ -11,7 +11,6 @@
 buildPythonPackage rec {
   pname = "hyppo";
   version = "0.1.3";
-
   disabled = isPy27;
 
   src = fetchFromGitHub {
@@ -29,7 +28,7 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [ pytestCheckHook pytestcov ];
-  pytestFlagsArray = [ "--ignore=docs" ];
+  disabledTestPaths = [ "docs" ];
 
   meta = with lib; {
     homepage = "https://github.com/neurodata/hyppo";
