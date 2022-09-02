From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] {jam,ftjam}: cross-compile without binfmt_misc
Date: Fri, 02 Sep 2022 16:36:52 +0000
Message-ID: <189487.patch.4d4d4587ec31@nixpkgs.nixlore.dev>
In-Reply-To: <189487@nixpkgs.nixlore.dev>
References: <189487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189487/commits/4d4d4587ec31b1d722c8aa8074026144c5927b36
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jam is bootstrapped and then recompiled, which requires us to customize
the build as the upstream doesn't understand cross compilation. We first
build the bootstrap under the build platform, then rebuild any source
files again using the build platform, and finally build the target
binary separately.
---
 .../tools/build-managers/jam/default.nix      | 37 +++++++++++++------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
index 0156b60660ca..192c27682ab5 100644
--- a/pkgs/development/tools/build-managers/jam/default.nix
+++ b/pkgs/development/tools/build-managers/jam/default.nix
@@ -1,7 +1,8 @@
-{ lib, stdenv, fetchurl, bison }:
+{ lib, stdenv, fetchurl, bison, buildPackages }:
 
 let
   mkJam = { meta ? { }, ... } @ args: stdenv.mkDerivation (args // {
+    depsBuildBuild = [ buildPackages.stdenv.cc ];
     nativeBuildInputs = [ bison ];
 
     # Jambase expects ar to have flags.
@@ -9,13 +10,21 @@ let
       export AR="$AR rc"
     '';
 
+    LOCATE_TARGET = "bin.unix";
+
+    buildPhase = ''
+      runHook preBuild
+      make $makeFlags jam0
+      ./jam0 -j$NIX_BUILD_CORES -sCC=${buildPackages.stdenv.cc.targetPrefix}cc jambase.c
+      ./jam0 -j$NIX_BUILD_CORES
+      runHook postBuild
+    '';
+
     installPhase = ''
       runHook preInstall
-
-      ./jam0 -j$NIX_BUILD_CORES -sBINDIR=$out/bin install
-      mkdir -p $out/doc/jam
+      mkdir -p $out/bin $out/doc/jam
+      cp bin.unix/jam $out/bin/jam
       cp *.html $out/doc/jam
-
       runHook postInstall
     '';
 
@@ -35,8 +44,6 @@ in
   in mkJam {
     inherit pname version;
 
-    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
     src = fetchurl {
       url = "https://swarm.workshop.perforce.com/projects/perforce_software-jam/download/main/${pname}-${version}.tar";
       sha256 = "19xkvkpycxfsncxvin6yqrql3x3z9ypc1j8kzls5k659q4kv5rmc";
@@ -55,15 +62,23 @@ in
   in mkJam {
     inherit pname version;
 
-    postPatch = ''
-      substituteInPlace Jamfile --replace strip ${stdenv.cc.targetPrefix}strip
-    '';
-
     src = fetchurl {
       url = "https://downloads.sourceforge.net/project/freetype/${pname}/${version}/${pname}-${version}.tar.bz2";
       hash = "sha256-6JdzUAqSkS3pGOn+v/q+S2vOedaa8ZRDX04DK4ptZqM=";
     };
 
+    postPatch = ''
+      substituteInPlace Jamfile --replace strip ${stdenv.cc.targetPrefix}strip
+    '';
+
+    # Doesn't understand how to cross compile once bootstrapped, so we'll just
+    # use the Makefile for the bootstrapping portion.
+    configurePlatforms = [ "build" "target" ];
+    configureFlags = [
+      "CC=${buildPackages.stdenv.cc.targetPrefix}cc"
+      "--host=${stdenv.buildPlatform.config}"
+    ];
+
     meta = with lib; {
       description = "FreeType's enhanced, backwards-compatible Jam clone";
       homepage = "https://freetype.org/jam/";
