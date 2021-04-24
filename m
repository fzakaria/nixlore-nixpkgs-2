From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Include $makeFlags and reuse src
Date: Sat, 24 Apr 2021 12:48:08 +0000
Message-ID: <120525.patch.d72c69495bcd@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/d72c69495bcdd78abee9a55b45f73c07f4946d37
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/gurobi/default.nix  | 4 ++--
 pkgs/development/python-modules/gurobipy/linux.nix | 9 +++------
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
index c693c4d3d56d..5251a413e521 100644
--- a/pkgs/applications/science/math/gurobi/default.nix
+++ b/pkgs/applications/science/math/gurobi/default.nix
@@ -17,14 +17,14 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   buildPhase = ''
-    make --directory=src/build
+    make --directory=src/build $makeFlags
   '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp bin/* $out/bin/
     rm $out/bin/gurobi.sh
-    rm $out/bin/python3.7
+    rm $out/bin/python*
 
     cp lib/gurobi.py $out/bin/gurobi.sh
 
diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index 2459d7eaed05..61b023bae215 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -1,12 +1,9 @@
-{ lib, fetchurl, python }:
+{ python, gurobi }:
 
-python.pkgs.buildPythonPackage rec {
+python.pkgs.buildPythonPackage {
   pname = "gurobipy";
   version = "9.1.2";
-  src = fetchurl {
-    url = "https://packages.gurobi.com/${lib.versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
-    sha256 = "7f60bd675f79476bb2b32cd632aa1d470f8246f2b033b7652d8de86f6e7e429b";
-  };
+  src = gurobi.src;
   setSourceRoot = "sourceRoot=$(echo gurobi*/*64)";
   patches = [ ./no-clever-setup.patch ];
   postInstall = "mv lib/libgurobi*.so* $out/lib";
