From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.packaging: Fix cross compilation
Date: Fri, 12 Mar 2021 14:17:59 +0000
Message-ID: <116059.patch.aea10825181b@nixpkgs.nixlore.dev>
In-Reply-To: <116059@nixpkgs.nixlore.dev>
References: <116059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116059/commits/aea10825181b2235e9afe28df6845dc4cb7e0f5c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/packaging/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
index 0a747a75768a..46834158a19c 100644
--- a/pkgs/development/python-modules/packaging/default.nix
+++ b/pkgs/development/python-modules/packaging/default.nix
@@ -6,6 +6,7 @@
 , pytestCheckHook
 , pretend
 , flit-core
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -22,20 +23,18 @@ buildPythonPackage rec {
     flit-core
   ];
 
-  propagatedBuildInputs = [ pyparsing six ];
+  propagatedBuildInputs = [ pyparsing setuptools six ];
 
   checkInputs = [
     pytestCheckHook
     pretend
   ];
 
-  checkPhase = ''
-    py.test tests
-  '';
-
   # Prevent circular dependency
   doCheck = false;
 
+  pythonImportsCheck = [ "packaging" ];
+
   meta = with lib; {
     description = "Core utilities for Python packages";
     homepage = "https://github.com/pypa/packaging";
