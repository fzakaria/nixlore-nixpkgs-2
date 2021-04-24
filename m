From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Use https and interpolate version in gurobipy url
Date: Sat, 24 Apr 2021 12:48:06 +0000
Message-ID: <120525.patch.c2fad7d2afef@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/c2fad7d2afefac53c367740a07b584231bf1c94b
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves review comments left by Sandro.
---
 .../science/math/gurobi/default.nix           | 10 +++---
 .../python-modules/gurobipy/linux.nix         | 34 +++++++++----------
 2 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
index c458a5dc2a28..40326288e892 100644
--- a/pkgs/applications/science/math/gurobi/default.nix
+++ b/pkgs/applications/science/math/gurobi/default.nix
@@ -1,13 +1,11 @@
 { stdenv, lib, fetchurl, autoPatchelfHook, python3 }:
 
-let
-  majorVersion = "9.1";
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "gurobi";
-  version = "${majorVersion}.2";
+  version = "9.1.2";
 
   src = with lib; fetchurl {
-    url = "http://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
+    url = "https://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
     sha256 = "7f60bd675f79476bb2b32cd632aa1d470f8246f2b033b7652d8de86f6e7e429b";
   };
 
@@ -47,7 +45,7 @@ in stdenv.mkDerivation rec {
     ln -s $out/lib/gurobi-javadoc.jar $out/share/java/
   '';
 
-  passthru.libSuffix = lib.replaceStrings ["."] [""] majorVersion;
+  passthru.libSuffix = lib.replaceStrings ["."] [""] (lib.versions.majorMinor version);
 
   meta = with lib; {
     description = "Optimization solver for mathematical programming";
diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index 830dd675a05b..b68b5b9ea687 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -1,19 +1,19 @@
-{ fetchurl, python }:
+{ lib, fetchurl, python }:
 assert with python.pkgs; isPy27 || isPy36 || isPy37 || isPy38 || isPy39;
 
-python.pkgs.buildPythonPackage
-  { pname = "gurobipy";
-    version = "9.1.2";
-    src = fetchurl
-      { url = "http://packages.gurobi.com/9.1/gurobi9.1.2_linux64.tar.gz";
-        sha256 = "7f60bd675f79476bb2b32cd632aa1d470f8246f2b033b7652d8de86f6e7e429b";
-      };
-    setSourceRoot = "sourceRoot=$(echo gurobi*/*64)";
-    patches = [ ./no-clever-setup.patch ];
-    postInstall = "mv lib/libgurobi*.so* $out/lib";
-    postFixup =
-      ''
-        patchelf --set-rpath $out/lib \
-          $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
-      '';
-  }
+python.pkgs.buildPythonPackage rec {
+  pname = "gurobipy";
+  version = "9.1.2";
+  src = fetchurl {
+    url = "https://packages.gurobi.com/${lib.versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
+    sha256 = "7f60bd675f79476bb2b32cd632aa1d470f8246f2b033b7652d8de86f6e7e429b";
+  };
+  setSourceRoot = "sourceRoot=$(echo gurobi*/*64)";
+  patches = [ ./no-clever-setup.patch ];
+  postInstall = "mv lib/libgurobi*.so* $out/lib";
+  postFixup =
+    ''
+      patchelf --set-rpath $out/lib \
+        $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
+    '';
+}
