From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: use libgcc from pkgsHostHost
Date: Mon, 09 Oct 2023 10:19:01 +0000
Message-ID: <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
In-Reply-To: <259964@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964/commits/be6561ee4b605cdb3676a08334410af496988deb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc depends on buildPackages.glibc for locale things.

buildPackages.glibc depended on buildPackages.libgcc, which, since
it's GCC, depends on the target's bintools, which depend on the
target's glibc, which, again, depends on buildPackages.glibc, causing
an infinute recursion when evaluating buildPackages.glibc when glibc
hasn't come from stdenv (e.g. on musl).

It's unlikely that buildPackages.glibc needs anything to do with the
target, so I've broken the cycle by having it use
pkgsHostHost.libgcc.

This fixes cross compilation from musl to glibc.
---
 pkgs/development/libraries/glibc/default.nix | 24 ++++++++++----------
 pkgs/top-level/all-packages.nix              |  8 +++----
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 1c822bf1ed01..f2ed3296158e 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -3,8 +3,9 @@
 , profilingLibraries ? false
 , withGd ? false
 , withLibcrypt? false
-, buildPackages
-, libgcc
+, pkgsBuildHost
+, pkgsHostHost
+, libgccHostHost ? pkgsHostHost.libgcc
 }:
 
 let
@@ -17,7 +18,7 @@ in
 
 (callPackage ./common.nix { inherit stdenv; } {
   inherit withLinuxHeaders withGd profilingLibraries withLibcrypt;
-  pname = "glibc" + lib.optionalString withGd "-gd" + lib.optionalString (stdenv.cc.isGNU && libgcc==null) "-nolibgcc";
+  pname = "glibc" + lib.optionalString withGd "-gd" + lib.optionalString (stdenv.cc.isGNU && libgccHostHost==null) "-nolibgcc";
 }).overrideAttrs(previousAttrs: {
 
     # Note:
@@ -91,8 +92,8 @@ in
     #
     makeFlags =
       (previousAttrs.makeFlags or [])
-      ++ lib.optionals (libgcc != null) [
-        "user-defined-trusted-dirs=${libgcc}/lib"
+      ++ lib.optionals (libgccHostHost != null) [
+        "user-defined-trusted-dirs=${libgccHostHost}/lib"
       ];
 
     postInstall = previousAttrs.postInstall + (if stdenv.hostPlatform == stdenv.buildPlatform then ''
@@ -101,11 +102,11 @@ in
     '' else lib.optionalString stdenv.buildPlatform.isLinux ''
       # This is based on http://www.linuxfromscratch.org/lfs/view/development/chapter06/glibc.html
       # Instead of using their patch to build a build-native localedef,
-      # we simply use the one from buildPackages
+      # we simply use the one from pkgsBuildHost
       pushd ../glibc-2*/localedata
       export I18NPATH=$PWD GCONV_PATH=$PWD/../iconvdata
-      mkdir -p $NIX_BUILD_TOP/${buildPackages.glibc}/lib/locale
-      ${lib.getBin buildPackages.glibc}/bin/localedef \
+      mkdir -p $NIX_BUILD_TOP/${pkgsBuildHost.glibc}/lib/locale
+      ${lib.getBin pkgsBuildHost.glibc}/bin/localedef \
         --alias-file=../intl/locale.alias \
         -i locales/C \
         -f charmaps/UTF-8 \
@@ -115,7 +116,7 @@ in
           else
             "--big-endian"} \
         C.UTF-8
-      cp -r $NIX_BUILD_TOP/${buildPackages.glibc}/lib/locale $out/lib
+      cp -r $NIX_BUILD_TOP/${pkgsBuildHost.glibc}/lib/locale $out/lib
       popd
     '') + ''
 
@@ -167,10 +168,9 @@ in
 
     passthru =
       (previousAttrs.passthru or {})
-      // lib.optionalAttrs (libgcc != null) {
-        inherit libgcc;
+      // lib.optionalAttrs (libgccHostHost != null) {
+        libgcc = libgccHostHost;
       };
 
   meta = (previousAttrs.meta or {}) // { description = "The GNU C Library"; };
 })
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4af87459a2b..bb52e41cc55f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21787,10 +21787,10 @@ with pkgs;
   # Being redundant to avoid cycles on boot. TODO: find a better way
   glibcCross = callPackage ../development/libraries/glibc {
     stdenv = gccCrossLibcStdenv; # doesn't compile without gcc
-    libgcc = callPackage ../development/libraries/gcc/libgcc {
-      gcc = gccCrossLibcStdenv.cc;
-      glibc = glibcCross.override { libgcc = null; };
-      stdenvNoLibs = gccCrossLibcStdenv;
+    libgccHostHost = pkgsHostHost.callPackage ../development/libraries/gcc/libgcc {
+      gcc = pkgsHostHost.gccCrossLibcStdenv.cc;
+      glibc = pkgsHostHost.glibcCross.override { libgccHostHost = null; };
+      stdenvNoLibs = pkgsHostHost.gccCrossLibcStdenv;
     };
   };
 
