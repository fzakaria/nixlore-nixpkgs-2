From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] stdenv: add rebootstrap parameter
Date: Sat, 07 Jan 2023 11:27:20 +0000
Message-ID: <209459.patch.e5a38df59b3e@nixpkgs.nixlore.dev>
In-Reply-To: <209459@nixpkgs.nixlore.dev>
References: <209459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209459/commits/e5a38df59b3e7e84a43d054deee0524252e667db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix   |  3 +++
 pkgs/stdenv/custom/default.nix  |  3 +++
 pkgs/stdenv/darwin/default.nix  |  2 ++
 pkgs/stdenv/default.nix         |  7 ++++++
 pkgs/stdenv/freebsd/default.nix |  3 +++
 pkgs/stdenv/linux/default.nix   | 41 ++++++++++++++++++++++-----------
 pkgs/stdenv/native/default.nix  |  2 ++
 pkgs/top-level/default.nix      |  4 +++-
 8 files changed, 50 insertions(+), 15 deletions(-)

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
index 6cc6271eedbe..78c9b7dc489d 100644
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
index 181936de5ded..905dfddc4354 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -55,7 +55,7 @@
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
 
@@ -140,7 +140,7 @@ let
 
 
   # Download and unpack the bootstrap tools (coreutils, GCC, Glibc, ...).
-  bootstrapTools = (import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
+  unpackBootstrapTools = bootstrapFiles: (import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
     inherit system bootstrapFiles;
     extraAttrs = lib.optionalAttrs config.contentAddressedByDefault {
       __contentAddressed = true;
@@ -156,10 +156,9 @@ let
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
@@ -203,30 +202,44 @@ let
           '';
         });
 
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
     };
 
 in
-  assert bootstrapTools.passthru.isFromBootstrapFiles or false;  # sanity check
-[
 
-  ({}: {
-    __raw = true;
+# when rebootstrapping, we first prepend a copy of the stdenv stages
+# that use the fetched bootstrapFiles:
+lib.optionals rebootstrap (import ./. (args // { rebootstrap = false; })) ++
 
+[
+  (prevStage: {
+    __raw = true;
     gcc-unwrapped = null;
     binutils = null;
     coreutils = null;
     gnugrep = null;
+    bootstrapTools =
+      unpackBootstrapTools
+        (if   rebootstrap
+         then prevStage.freshBootstrapTools.bootstrapFiles // { passthru.isFromBootstrapFiles = true; }
+         else bootstrapFiles);
   })
 
   # Build a dummy stdenv with no GCC or working fetchurl.  This is
   # because we need a stdenv to build the GCC wrapper and fetchurl.
-  (prevStage: stageFun prevStage {
+  #
+  # resulting stage0 stdenv:
+  # - coreutils, binutils, glibc, gcc: from bootstrapFiles
+  ({ bootstrapTools, ...}@prevStage:
+    assert bootstrapTools.passthru.isFromBootstrapFiles or false;  # sanity check
+    stageFun prevStage {
     name = "bootstrap-stage0";
 
     overrides = self: super: {
@@ -326,7 +339,7 @@ in
       name = "bootstrap-stage-xgcc";
       overrides = final: prev: {
         inherit (prevStage) ccWrapperStdenv coreutils gnugrep gettext bison texinfo zlib gnum4 perl;
-        patchelf = bootstrapTools;
+        patchelf = prevStage.bootstrapTools;
         ${localSystem.libc} = getLibc prevStage;
         gmp      = prev.gmp.override { cxx = false; };
         gcc-unwrapped =
@@ -561,7 +574,7 @@ in
   # dependency (`nix-store -qR') on bootstrapTools or the first
   # binutils built.
   #
-  (prevStage:
+  ({ bootstrapTools, ...}@prevStage:
     # previous stage4 stdenv; see stage3 comment regarding gcc,
     # which applies here as well.
     assert isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index bae4ff2c93b2..6082a2e1d073 100644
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
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index b32aabc3a1fd..1cf567813280 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -38,6 +38,8 @@
   # list it returns.
   stdenvStages ? import ../stdenv
 
+, rebootstrap ? false
+
 , # Ignore unexpected args.
   ...
 } @ args:
@@ -123,7 +125,7 @@ in let
   boot = import ../stdenv/booter.nix { inherit lib allPackages; };
 
   stages = stdenvStages {
-    inherit lib localSystem crossSystem config overlays crossOverlays;
+    inherit lib localSystem crossSystem config overlays crossOverlays rebootstrap;
   };
 
   pkgs = boot stages;
