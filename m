From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc: rename enablePlugin to enablePlugins
Date: Fri, 24 Feb 2023 07:08:43 +0000
Message-ID: <217978.patch.983b88d0ace3@nixpkgs.nixlore.dev>
In-Reply-To: <217978@nixpkgs.nixlore.dev>
References: <217978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217978/commits/983b88d0ace378498c3afebf8d0e62a7ec270b81
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit implements @SuperSandro2000's suggestion that
`enablePlugins` is a better name for this option:

  https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113597885

This makes a lot of sense.  The option does not enable one specific
plugin, and in fact does not necessarily enable *all* plugins
either.  Rather, it enables the general infrastructure for gcc
plugins.

For example, you can combine `--enable-plugins` with
`--disable-libcc1` (which is the GDB plugin).
---
 pkgs/development/compilers/gcc/10/default.nix             | 4 ++--
 pkgs/development/compilers/gcc/11/default.nix             | 6 +++---
 pkgs/development/compilers/gcc/12/default.nix             | 6 +++---
 pkgs/development/compilers/gcc/4.8/default.nix            | 4 ++--
 pkgs/development/compilers/gcc/4.9/default.nix            | 4 ++--
 pkgs/development/compilers/gcc/6/default.nix              | 4 ++--
 pkgs/development/compilers/gcc/7/default.nix              | 4 ++--
 pkgs/development/compilers/gcc/8/default.nix              | 4 ++--
 pkgs/development/compilers/gcc/9/default.nix              | 4 ++--
 pkgs/development/compilers/gcc/common/configure-flags.nix | 8 ++++----
 10 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index f470cb120de1..410a5618fa66 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -18,7 +18,7 @@
 , zlib ? null
 , gnatboot ? null
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -104,7 +104,7 @@ let majorVersion = "10";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index 3919fbe89f38..bfcbd09ca021 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -18,7 +18,7 @@
 , zlib ? null
 , gnatboot ? null
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -27,7 +27,7 @@
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 , libxcrypt
-, disableGdbPlugin ? !enablePlugin
+, disableGdbPlugin ? !enablePlugins
 }:
 
 # Make sure we get GNU sed.
@@ -115,7 +115,7 @@ let majorVersion = "11";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         disableGdbPlugin
         enableShared
         disableBootstrap
diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index 562d7113b6a2..3a6c2b484928 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -19,7 +19,7 @@
 , libucontext ? null
 , gnatboot ? null
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -28,7 +28,7 @@
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 , libxcrypt
-, disableGdbPlugin ? !enablePlugin
+, disableGdbPlugin ? !enablePlugins
 }:
 
 # Make sure we get GNU sed.
@@ -148,7 +148,7 @@ let majorVersion = "12";
         disableGdbPlugin
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 99c8ef399b5d..da61d6d098a5 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -22,7 +22,7 @@
 , libXrandr ? null, libXi ? null
 , x11Support ? langJava
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -137,7 +137,7 @@ let majorVersion = "4";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index d966b75d377b..ef0e92ce7418 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -22,7 +22,7 @@
 , libXrandr ? null, libXi ? null
 , x11Support ? langJava
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -153,7 +153,7 @@ let majorVersion = "4";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index 953f931fa819..b9322eebecd4 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -25,7 +25,7 @@
 , libXrandr ? null, libXi ? null
 , x11Support ? langJava
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -141,7 +141,7 @@ let majorVersion = "6";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchFromGitHub
         fetchpatch
diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index ab80d3189377..98288fbe85cc 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -15,7 +15,7 @@
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -112,7 +112,7 @@ let majorVersion = "7";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index a929663dca2e..e8ca3d07e6f8 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -15,7 +15,7 @@
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -94,7 +94,7 @@ let majorVersion = "8";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 6da17fb09451..ee14a68b68aa 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -18,7 +18,7 @@
 , zlib ? null
 , gnatboot ? null
 , enableMultilib ? false
-, enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enablePlugins ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -105,7 +105,7 @@ let majorVersion = "9";
         crossStageStatic
         enableLTO
         enableMultilib
-        enablePlugin
+        enablePlugins
         enableShared
         fetchpatch
         fetchurl
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index eadc6967acfc..62195200275d 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -10,8 +10,8 @@
 
 , enableLTO
 , enableMultilib
-, enablePlugin
-, disableGdbPlugin ? !enablePlugin
+, enablePlugins
+, disableGdbPlugin ? !enablePlugins
 , enableShared
 
 , langC
@@ -27,7 +27,7 @@
 , disableBootstrap ? stdenv.targetPlatform != stdenv.hostPlatform
 }:
 
-assert !enablePlugin -> disableGdbPlugin;
+assert !enablePlugins -> disableGdbPlugin;
 assert langJava -> lib.versionOlder version "7";
 
 # Note [Windows Exception Handling]
@@ -174,7 +174,7 @@ let
       then ["--enable-multilib" "--disable-libquadmath"]
       else ["--disable-multilib"])
     ++ lib.optional (!enableShared) "--disable-shared"
-    ++ lib.singleton (lib.enableFeature enablePlugin "plugin")
+    ++ lib.singleton (lib.enableFeature enablePlugins "plugin")
     # Libcc1 is the GCC cc1 plugin for the GDB debugger which is only used by gdb
     ++ lib.optional disableGdbPlugin "--disable-libcc1"
 
