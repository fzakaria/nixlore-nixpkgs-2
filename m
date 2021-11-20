From: =?utf-8?q?Rasmus_Pr=C3=A9centh?= <rasmus@precenth.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.envisage: disable tests of broken optional feature
Date: Sat, 20 Nov 2021 19:57:04 +0000
Message-ID: <146790.patch.e19fe85e84db@nixpkgs.nixlore.dev>
In-Reply-To: <146790@nixpkgs.nixlore.dev>
References: <146790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146790/commits/e19fe85e84db636ab12a86f11571370825872360
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/envisage/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/envisage/default.nix b/pkgs/development/python-modules/envisage/default.nix
index 20051804328b..153d43aed8ef 100644
--- a/pkgs/development/python-modules/envisage/default.nix
+++ b/pkgs/development/python-modules/envisage/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchPypi, isPy27
 , buildPythonPackage
 , traits, apptools, pytestCheckHook
-, ipykernel, ipython, setuptools
+, ipython, setuptools
 }:
 
 buildPythonPackage rec {
@@ -15,6 +15,8 @@ buildPythonPackage rec {
     sha256 = "8864c29aa344f7ac26eeb94788798f2d0cc791dcf95c632da8d79ebc580e114c";
   };
 
+  # for the optional dependency ipykernel, only versions < 6 are
+  # supported, so it's not included in the tests, and not propagated
   propagatedBuildInputs = [ traits apptools setuptools ];
 
   preCheck = ''
@@ -22,7 +24,7 @@ buildPythonPackage rec {
   '';
 
   checkInputs = [
-    ipykernel ipython pytestCheckHook
+    ipython pytestCheckHook
   ];
 
   meta = with lib; {
