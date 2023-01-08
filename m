From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] stdenv: add rebootstrap parameter
Date: Sun, 08 Jan 2023 00:58:18 +0000
Message-ID: <209601.patch.1a0bdc0de1ba@nixpkgs.nixlore.dev>
In-Reply-To: <209601@nixpkgs.nixlore.dev>
References: <209601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209601/commits/1a0bdc0de1bad45adb17f1706f34bda6c8abdf06
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix   |  3 +++
 pkgs/stdenv/custom/default.nix  |  3 +++
 pkgs/stdenv/darwin/default.nix  |  2 ++
 pkgs/stdenv/default.nix         |  7 +++++++
 pkgs/stdenv/freebsd/default.nix |  3 +++
 pkgs/stdenv/linux/default.nix   | 32 ++++++++++++++++++++------------
 pkgs/stdenv/native/default.nix  |  2 ++
 7 files changed, 40 insertions(+), 12 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index bf410ec0a684..ddafa3d2c9ae 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -1,7 +1,10 @@
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
+, rebootstrap ? false
 }:
 
+assert rebootstrap -> throw "bootstrapping is irrelevant to stdenv/cross";
+
 let
   bootStages = import ../. {
     inherit lib localSystem overlays;
diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index 4c7380118f7d..9fc4a069f0c6 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -1,7 +1,10 @@
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
+, rebootstrap ? false
 }:
 
+assert rebootstrap -> throw "bootstrapping is not relevant to stdenv/custom";
+
 assert crossSystem == localSystem;
 
 let
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 76c44870f4ad..aad704f324d2 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -34,9 +34,11 @@
       cpio = fetch { file = "cpio"; sha256 = "sha256-SWkwvLaFyV44kLKL2nx720SvcL4ej/p2V/bX3uqAGO0="; };
       tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "sha256-kRC/bhCmlD4L7KAvJQgcukk7AinkMz4IwmG1rqlh5tA="; executable = false; };
     }
+, rebootstrap ? false
 }:
 
 assert crossSystem == localSystem;
+assert rebootstrap -> throw "darwin does not yet support automatic rebootstrapping";
 
 let
   inherit (localSystem) system;
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 7a2ad665e09d..ccee907f8bb6 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -8,6 +8,13 @@
   lib
   # Args to pass on to the pkgset builder, too
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
+
+# If true, the bootstrapFiles will be rebuilt, resulting in a stdenv
+# built by the same compiler as its bootstrap tools.  Turning this
+# feature on will considerably increase the rebuild cycle, but may
+# help with troubleshooting the bootstrap.
+, rebootstrap ? false
+
 } @ args:
 
 let
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index de6608587605..3eafa152302c 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -1,7 +1,10 @@
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
+, rebootstrap ? false
 }:
 
+assert rebootstrap -> throw "stdenv/freebsd does not yet support automatic rebootstrapping";
+
 assert crossSystem == localSystem;
 let inherit (localSystem) system;
     fetchURL = import <nix/fetchurl.nix>;
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 870fb04c3883..d1d8475d0227 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -58,7 +58,7 @@
 #     $ nix-tree --derivation $(nix-instantiate -A stdenv)
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
-
+, rebootstrap ? false
 , bootstrapFiles ?
   let table = {
     glibc = {
@@ -93,7 +93,7 @@
   files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
     else (abort "unsupported platform for the pure Linux stdenv"));
   in files
-}:
+} @args:
 
 assert crossSystem == localSystem;
 
@@ -117,7 +117,7 @@ let
 
 
   # Download and unpack the bootstrap tools (coreutils, GCC, Glibc, ...).
-  bootstrapTools = import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
+  unpackBootstrapTools = bootstrapFiles: import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
     inherit system bootstrapFiles;
     extraAttrs = lib.optionalAttrs
       config.contentAddressedByDefault
@@ -135,10 +135,9 @@ let
   # the bootstrap.  In all stages, we build an stdenv and the package
   # set that can be built with that stdenv.
   stageFun = prevStage:
-    { name, overrides ? (self: super: {}), extraNativeBuildInputs ? [] }:
+    { name, overrides ? (self: super: {}), extraNativeBuildInputs ? [], bootstrapTools ? prevStage.bootstrapTools }:
 
     let
-
       thisStdenv = import ../generic {
         name = "${name}-stdenv-linux";
         buildPlatform = localSystem;
@@ -177,9 +176,11 @@ let
           stdenvNoCC = prevStage.ccWrapperStdenv;
         };
 
-        overrides = self: super: (overrides self super) // { fetchurl = thisStdenv.fetchurlBoot; };
+        overrides = self: super: (overrides self super) // {
+          fetchurl = thisStdenv.fetchurlBoot;
+          inherit bootstrapTools;
+        };
       };
-
     in {
       inherit config overlays;
       stdenv = thisStdenv;
@@ -187,15 +188,22 @@ let
 
 in
 
-[
+# when rebootstrapping, we first prepend a copy of the stdenv stages
+# that use the fetched bootstrapFiles:
+lib.optionals rebootstrap (import ./. (args // { rebootstrap = false; })) ++
 
-  ({}: {
+[
+  (prevStage: {
     __raw = true;
-
     gcc-unwrapped = null;
     binutils = null;
     coreutils = null;
     gnugrep = null;
+    bootstrapTools =
+      unpackBootstrapTools
+        (if   rebootstrap
+         then prevStage.freshBootstrapTools.bootstrapFiles
+         else bootstrapFiles);
   })
 
   # Build a dummy stdenv with no GCC or working fetchurl.  This is
@@ -203,7 +211,7 @@ in
   #
   # resulting stage0 stdenv:
   # - coreutils, binutils, glibc, gcc: from bootstrapFiles
-  (prevStage: stageFun prevStage {
+  ({ bootstrapTools, ...}@prevStage: stageFun prevStage {
     name = "bootstrap-stage0";
 
     overrides = self: super: {
@@ -477,7 +485,7 @@ in
   #        and the bootstrapTools-built, statically-linked
   #        lib{mpfr,mpc,gmp,isl}.a which are linked into the final gcc
   #        (see commit cfde88976ba4cddd01b1bb28b40afd12ea93a11d).
-  (prevStage: {
+  ({ bootstrapTools, ...}@prevStage: {
     inherit config overlays;
     stdenv = import ../generic rec {
       name = "stdenv-linux";
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 87862b84bc1b..c50799db1e51 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -1,8 +1,10 @@
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
+, rebootstrap
 }:
 
 assert crossSystem == localSystem;
+assert rebootstrap -> throw "stdenv/native does not yet support automatic rebootstrapping";
 
 let
   inherit (localSystem) system;
