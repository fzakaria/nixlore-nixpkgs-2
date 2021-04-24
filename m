From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Small review fixes
Date: Sat, 24 Apr 2021 12:48:07 +0000
Message-ID: <120525.patch.77d72827599a@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/77d72827599a8667e38fa7d56ab430b5e419e52b
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/gurobi/default.nix  | 8 +++-----
 pkgs/development/python-modules/gurobipy/linux.nix | 1 -
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
index 40326288e892..c693c4d3d56d 100644
--- a/pkgs/applications/science/math/gurobi/default.nix
+++ b/pkgs/applications/science/math/gurobi/default.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation rec {
   pname = "gurobi";
   version = "9.1.2";
 
-  src = with lib; fetchurl {
-    url = "https://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
+  src = fetchurl {
+    url = "https://packages.gurobi.com/${lib.versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
     sha256 = "7f60bd675f79476bb2b32cd632aa1d470f8246f2b033b7652d8de86f6e7e429b";
   };
 
@@ -17,9 +17,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   buildPhase = ''
-    cd src/build
-    make
-    cd ../..
+    make --directory=src/build
   '';
 
   installPhase = ''
diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index b68b5b9ea687..2459d7eaed05 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -1,5 +1,4 @@
 { lib, fetchurl, python }:
-assert with python.pkgs; isPy27 || isPy36 || isPy37 || isPy38 || isPy39;
 
 python.pkgs.buildPythonPackage rec {
   pname = "gurobipy";
