From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] graalvm*-ce: re-added darwin support
Date: Thu, 09 Feb 2023 22:21:48 +0000
Message-ID: <215583.patch.0b6052b8b07b@nixpkgs.nixlore.dev>
In-Reply-To: <215583@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583/commits/0b6052b8b07bf8537f0e854ec5e81b343342ecdd
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/buildGraalvm.nix   | 7 ++++---
 .../graalvm/community-edition/buildGraalvmProduct.nix      | 2 +-
 .../compilers/graalvm/community-edition/default.nix        | 3 ++-
 pkgs/top-level/all-packages.nix                            | 4 +++-
 4 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 4d81674bdb8a..88ab5866dad3 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -5,6 +5,7 @@
 , cairo
 , cups
 , fontconfig
+, Foundation
 , glib
 , gtk3
 , gtkSupport ? stdenv.isLinux
@@ -71,10 +72,11 @@ let
       ++ lib.optional stdenv.isLinux autoPatchelfHook
       ++ mapProductsList "nativeBuildInputs";
 
-    propagatedBuildInputs = [ setJavaClassPath ]
+    propagatedBuildInputs = [ setJavaClassPath zlib ]
+      ++ lib.optional stdenv.isDarwin Foundation
       ++ mapProductsList "propagatedBuildInputs";
 
-    buildInputs = [
+    buildInputs = lib.optionals stdenv.isLinux [
       alsa-lib # libasound.so wanted by lib/libjsound.so
       fontconfig
       stdenv.cc.cc.lib # libstdc++.so.6
@@ -83,7 +85,6 @@ let
       xorg.libXi
       xorg.libXrender
       xorg.libXtst
-      zlib
     ] ++ mapProductsList "buildInputs";
 
     preInstall = concatProducts "preInstall";
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
index 0cc559bdc5a3..75a8e527b5ba 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (args // {
   pname = "${product}-java${javaVersion}";
 
   nativeBuildInputs = [ perl unzip makeWrapper ]
-    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+    ++ lib.optional stdenv.isLinux autoPatchelfHook
     ++ extraNativeBuildInputs;
 
   buildInputs = [
diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index d328c8741297..c5e1e452a2de 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -2,10 +2,11 @@
 , stdenv
 , callPackage
 , fetchurl
+, Foundation
 }:
 
 let
-  buildGraalvm = callPackage ./buildGraalvm.nix { };
+  buildGraalvm = callPackage ./buildGraalvm.nix { inherit Foundation; };
   buildGraalvmProduct = callPackage ./buildGraalvmProduct.nix { };
   sources = javaVersion: builtins.fromJSON (builtins.readFile (./. + "/graalvm${javaVersion}-ce-sources.json"));
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b997e0662649..24181c424147 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14985,7 +14985,9 @@ with pkgs;
   openjdk_headless = jdk_headless;
 
   graalvmCEPackages =
-    recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition { });
+    recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition {
+      inherit (darwin.apple_sdk.frameworks) Foundation;
+    });
   graalvm11-ce = graalvmCEPackages.graalvm11-ce;
   graalvm17-ce = graalvmCEPackages.graalvm17-ce;
   buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image {
