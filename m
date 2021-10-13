From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] stdenv: fix multi-stage bootstrap tools build
Date: Wed, 13 Oct 2021 03:39:06 +0000
Message-ID: <141448.patch.c303c8975417@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/c303c8975417c50e1f04a65945d107065b617818
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix              |  2 +-
 pkgs/stdenv/custom/default.nix             |  2 +-
 pkgs/stdenv/default.nix                    |  2 +-
 pkgs/stdenv/freebsd/default.nix            |  2 +-
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 37 ++++++++++++++++------
 pkgs/stdenv/linux/scratch/stage1.nix       |  1 +
 pkgs/stdenv/linux/scratch/stage2.nix       |  3 +-
 pkgs/stdenv/linux/scratch/stage3.nix       |  2 +-
 pkgs/stdenv/native/default.nix             |  2 +-
 pkgs/top-level/default.nix                 |  5 ++-
 10 files changed, 40 insertions(+), 18 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 613b8d5304c0..b73b54c078a0 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? []
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
 }:
 
 let
diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index 4c7380118f7d..1bb978a93bdf 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? []
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index c71fc6658c1a..3358f016f049 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -7,7 +7,7 @@
 { # Args just for stdenvs' usage
   lib
   # Args to pass on to the pkgset builder, too
-, localSystem, crossSystem, config, overlays, crossOverlays ? []
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
 } @ args:
 
 let
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index ddcdc6a66e08..efffd1c468b7 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? []
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index a50b8e07724f..1e11902461d5 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -2,24 +2,35 @@
 , crossSystem ? null
 , nixpkgs ? import ../../..
 , pkgs ? import nixpkgs { inherit localSystem crossSystem; }
+, stage ? null
 }:
 
 let
   libc = pkgs.stdenv.cc.libc;
+  systemSuffix =
+    if crossSystem == null
+    then "-${localSystem.system}"
+    else "-${localSystem.system}-to-${crossSystem.system}";
+  stageSuffix = if stage == null then "" else "-${stage}";
+  suffix = "${systemSuffix}${stageSuffix}";
 in with pkgs; rec {
 
 
-  coreutilsMinimal = coreutils.override (args: {
+  coreutilsMinimal = (coreutils.override (args: {
     # We want coreutils without ACL/attr support.
     aclSupport = false;
     attrSupport = false;
     # Our tooling currently can't handle scripts in bin/, only ELFs and symlinks.
     singleBinary = "symlinks";
+  })).overrideAttrs (super: {
+    pname = "stdenv-bootstrap-coreutils${suffix}";
   });
 
-  tarMinimal = gnutar.override { acl = null; };
+  tarMinimal = (gnutar.override { acl = null; }).overrideAttrs (super: {
+    pname = "stdenv-bootstrap-tar${suffix}";
+  });
 
-  busyboxMinimal = busybox.override {
+  busyboxMinimal = (busybox.override {
     useMusl = !stdenv.targetPlatform.isSparc;
     enableStatic = true;
     enableMinimal = true;
@@ -32,21 +43,27 @@ in with pkgs; rec {
       CONFIG_TAR y
       CONFIG_UNXZ y
     '';
-  };
+  }).overrideAttrs (super: {
+    pname = "stdenv-bootstrap-busybox${suffix}";
+  });
 
-  bootGCC = gcc.cc.override { enableLTO = false; };
-  bootBinutils = binutils.bintools.override {
+  bootGCC = (gcc.cc.override { enableLTO = false; }).overrideAttrs (super: {
+    pname = "stdenv-bootstrap-gcc${suffix}";
+  });
+  bootBinutils = (binutils.bintools.override {
     withAllTargets = false;
     # Don't need two linkers, disable whatever's not primary/default.
     gold = false;
     # bootstrap is easier w/static
     enableShared = false;
-  };
+  }).overrideAttrs (super: {
+    pname = "stdenv-bootstrap-binutils${suffix}";
+  });
 
   build =
 
     stdenv.mkDerivation {
-      name = "stdenv-bootstrap-tools";
+      name = "stdenv-bootstrap-tools${suffix}";
 
       meta = {
         # Increase priority to unblock nixpkgs-unstable
@@ -204,7 +221,7 @@ in with pkgs; rec {
     };
 
   dist = stdenv.mkDerivation {
-    name = "stdenv-bootstrap-tools";
+    name = "stdenv-bootstrap-tools${suffix}";
 
     meta = {
       # Increase priority to unblock nixpkgs-unstable
@@ -247,7 +264,7 @@ in with pkgs; rec {
     else throw "unsupported libc";
 
   test = derivation {
-    name = "test-bootstrap-tools";
+    name = "test-bootstrap-tools${stage}";
     inherit (stdenv.hostPlatform) system; # We cannot "cross test"
     builder = bootstrapFiles.busybox;
     args = [ "ash" "-e" "-c" "eval \"$buildCommand\"" ];
diff --git a/pkgs/stdenv/linux/scratch/stage1.nix b/pkgs/stdenv/linux/scratch/stage1.nix
index 26388533ab96..e655eb06d15c 100644
--- a/pkgs/stdenv/linux/scratch/stage1.nix
+++ b/pkgs/stdenv/linux/scratch/stage1.nix
@@ -4,6 +4,7 @@ let
   make-bootstrap-tools = import ../make-bootstrap-tools.nix;
 in
   make-bootstrap-tools rec {
+    stage = "stage1";
     localSystem = {
       system = from;
     };
diff --git a/pkgs/stdenv/linux/scratch/stage2.nix b/pkgs/stdenv/linux/scratch/stage2.nix
index e077cb1da025..106abbfa2510 100644
--- a/pkgs/stdenv/linux/scratch/stage2.nix
+++ b/pkgs/stdenv/linux/scratch/stage2.nix
@@ -5,13 +5,14 @@ let
   make-bootstrap-tools = import ../make-bootstrap-tools.nix;
 in
   make-bootstrap-tools rec {
+    stage = "stage2";
     localSystem = {
       system = to;
     };
     inherit nixpkgs;
     pkgs = nixpkgs {
       inherit localSystem;
-      bootstrapTools = {
+      bootstrapFiles = {
         busybox = "${stage1.build}/on-server/busybox";
         bootstrapTools = "${stage1.build}/on-server/bootstrap-tools.tar.xz";
       };
diff --git a/pkgs/stdenv/linux/scratch/stage3.nix b/pkgs/stdenv/linux/scratch/stage3.nix
index e4d86093549d..ac9f257afe0c 100644
--- a/pkgs/stdenv/linux/scratch/stage3.nix
+++ b/pkgs/stdenv/linux/scratch/stage3.nix
@@ -11,7 +11,7 @@ in
     inherit nixpkgs;
     pkgs = nixpkgs {
       inherit localSystem;
-      bootstrapTools = {
+      bootstrapFiles = {
         busybox = "${stage2.build}/on-server/busybox";
         bootstrapTools = "${stage2.build}/on-server/bootstrap-tools.tar.xz";
       };
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 87862b84bc1b..a4c26c549cd4 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? []
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 10cf36d4d13e..1b3d7309d22e 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -38,6 +38,9 @@
   # list it returns.
   stdenvStages ? import ../stdenv
 
+, # The bootstrap files (binary "seeds") used to bootstrap stdenv
+  bootstrapFiles ? null
+
 , # Ignore unexpected args.
   ...
 } @ args:
@@ -116,7 +119,7 @@ in let
   boot = import ../stdenv/booter.nix { inherit lib allPackages; };
 
   stages = stdenvStages {
-    inherit lib localSystem crossSystem config overlays crossOverlays;
+    inherit lib localSystem crossSystem config overlays crossOverlays bootstrapFiles;
   };
 
   pkgs = boot stages;
