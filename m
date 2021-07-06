From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: switch the default sandbox shell from busybox to dash
Date: Tue, 06 Jul 2021 11:15:20 +0000
Message-ID: <129428.patch.694e1258bfd0@nixpkgs.nixlore.dev>
In-Reply-To: <129428@nixpkgs.nixlore.dev>
References: <129428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129428/commits/694e1258bfd0984c7f9370bb6fc65434f174fe03
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The size difference is negligible: 178K -> 195K for me.
As dash is the default /bin/sh for Debian (and Ubuntu) derivatives,
I trust it will be more reliable and suitable than busybox.
---
 .../linux/busybox/sandbox-shell.nix           | 26 -------------------
 pkgs/shells/dash/default.nix                  | 10 ++++---
 pkgs/tools/package-management/nix/default.nix |  8 +++---
 pkgs/top-level/all-packages.nix               | 11 ++++----
 4 files changed, 15 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/busybox/sandbox-shell.nix

diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
deleted file mode 100644
index fa70e5f91d80..000000000000
--- a/pkgs/os-specific/linux/busybox/sandbox-shell.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ busybox}:
-
-# Minimal shell for use as basic /bin/sh in sandbox builds
-busybox.override {
-  enableStatic = true;
-  enableMinimal = true;
-  extraConfig = ''
-    CONFIG_FEATURE_FANCY_ECHO y
-    CONFIG_FEATURE_SH_MATH y
-    CONFIG_FEATURE_SH_MATH_64 y
-    CONFIG_FEATURE_TEST_64 y
-
-    CONFIG_ASH y
-    CONFIG_ASH_OPTIMIZE_FOR_SIZE y
-
-    CONFIG_ASH_ALIAS y
-    CONFIG_ASH_BASH_COMPAT y
-    CONFIG_ASH_CMDCMD y
-    CONFIG_ASH_ECHO y
-    CONFIG_ASH_GETOPTS y
-    CONFIG_ASH_INTERNAL_GLOB y
-    CONFIG_ASH_JOB_CONTROL y
-    CONFIG_ASH_PRINTF y
-    CONFIG_ASH_TEST y
-  '';
-}
diff --git a/pkgs/shells/dash/default.nix b/pkgs/shells/dash/default.nix
index f044c41b73d6..c66879dfff26 100644
--- a/pkgs/shells/dash/default.nix
+++ b/pkgs/shells/dash/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, buildPackages, autoreconfHook, fetchurl, libedit }:
+{ lib, stdenv, buildPackages, autoreconfHook, fetchurl, libedit
+, enableMinimal ? false
+}:
 
 stdenv.mkDerivation rec {
   pname = "dash";
@@ -25,9 +27,11 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = lib.optional stdenv.isDarwin autoreconfHook;
-  buildInputs = [ libedit ];
+  buildInputs = lib.optionals (!enableMinimal) [ libedit ];
 
-  configureFlags = [ "--with-libedit" ];
+  configureFlags = lib.optionals (!enableMinimal) [ "--with-libedit" ];
+
+  postInstall = lib.optionalString enableMinimal ''rm -r "$out/share"'';
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6ba5135fdd6c..adf5195e81b1 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -15,9 +15,8 @@ common =
   , autoreconfHook, autoconf-archive, bison, flex
   , jq, libarchive, libcpuid
   , lowdown, mdbook
-  # Used by tests
-  , gtest
-  , busybox-sandbox-shell
+  , gtest # used by tests
+  , nix-sandbox-shell
   , storeDir
   , stateDir
   , confDir
@@ -30,7 +29,6 @@ common =
   , patches ? [ ]
   }:
   let
-     sh = busybox-sandbox-shell;
      nix = stdenv.mkDerivation rec {
       inherit pname version src patches;
 
@@ -130,7 +128,7 @@ common =
           "--disable-init-state"
         ]
         ++ lib.optionals stdenv.isLinux [
-          "--with-sandbox-shell=${sh}/bin/busybox"
+          "--with-sandbox-shell=${nix-sandbox-shell}${nix-sandbox-shell.shellPath}"
         ]
         ++ lib.optional (
             stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform ? nix && stdenv.hostPlatform.nix ? system
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed5db21296cf..9d94aff0701f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10369,6 +10369,11 @@ in
   undistract-me = callPackage ../shells/bash/undistract-me { };
 
   dash = callPackage ../shells/dash { };
+  nix-sandbox-shell =
+    # musl roadmap has RISC-V support projected for 1.1.20
+    if !stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.libc != "bionic"
+      then pkgsStatic.dash.override { enableMinimal = true; }
+      else            dash.override { enableMinimal = true; };
 
   dasht = callPackage ../tools/misc/dasht { };
 
@@ -20395,12 +20400,6 @@ in
   bridge-utils = callPackage ../os-specific/linux/bridge-utils { };
 
   busybox = callPackage ../os-specific/linux/busybox { };
-  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {
-    # musl roadmap has RISC-V support projected for 1.1.20
-    busybox = if !stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.libc != "bionic"
-              then pkgsStatic.busybox
-              else busybox;
-  };
 
   cachefilesd = callPackage ../os-specific/linux/cachefilesd { };
 
