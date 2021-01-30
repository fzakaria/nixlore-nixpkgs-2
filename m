From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arm-embedded: make gcc multi-lib (arm32 + thumb)
Date: Sat, 30 Jan 2021 16:11:21 +0000
Message-ID: <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
In-Reply-To: <111321@nixpkgs.nixlore.dev>
References: <111321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111321/commits/f053612885d5d9f0a4648364a7094989f3e1594c
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                                  | 3 +++
 pkgs/development/compilers/gcc/10/default.nix             | 2 +-
 pkgs/development/compilers/gcc/4.8/default.nix            | 2 +-
 pkgs/development/compilers/gcc/4.9/default.nix            | 2 +-
 pkgs/development/compilers/gcc/6/default.nix              | 2 +-
 pkgs/development/compilers/gcc/7/default.nix              | 2 +-
 pkgs/development/compilers/gcc/8/default.nix              | 2 +-
 pkgs/development/compilers/gcc/9/default.nix              | 2 +-
 pkgs/development/compilers/gcc/common/configure-flags.nix | 2 +-
 pkgs/development/compilers/gcc/common/platform-flags.nix  | 2 +-
 10 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index be87fb1d0694..cc800b83ec6f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -127,6 +127,9 @@ rec {
   arm-embedded = {
     config = "arm-none-eabi";
     libc = "newlib";
+    gcc = {
+      enableMultilib = true;
+    };
   };
   armhf-embedded = {
     config = "arm-none-eabihf";
diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index 07b0921ec184..cf3f4e9a4d54 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -21,7 +21,7 @@
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , gnatboot ? null
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 6a2121a82981..55a4828ddad1 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -26,7 +26,7 @@
 , libXrender ? null, xorgproto ? null
 , libXrandr ? null, libXi ? null
 , x11Support ? langJava
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index 709288559d1c..5ba1cc55977b 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -26,7 +26,7 @@
 , libXrender ? null, xorgproto ? null
 , libXrandr ? null, libXi ? null
 , x11Support ? langJava
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index fa7881e398a8..8ef92d48b06b 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -29,7 +29,7 @@
 , libXrender ? null, xorgproto ? null
 , libXrandr ? null, libXi ? null
 , x11Support ? langJava
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index 2ea9033ba63a..98d2f8f46fa6 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -19,7 +19,7 @@
 , libelf                      # optional, for link-time optimizations (LTO)
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 6ecf462d54d9..a5b210fc7624 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -19,7 +19,7 @@
 , libelf                      # optional, for link-time optimizations (LTO)
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 7f35f5c7bb99..7b35082b0908 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -22,7 +22,7 @@
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , gnatboot ? null
-, enableMultilib ? false
+, enableMultilib ? stdenv.targetPlatform.gcc.enableMultilib or false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 4bdec26fd993..de2d33b9941f 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -140,7 +140,7 @@ let
     ]
 
     ++ (if (enableMultilib || targetPlatform.isAvr)
-      then ["--enable-multilib" "--disable-libquadmath"]
+      then ["--enable-multilib" "--disable-libquadmath" "--with-multilib-list=rmprofile" ]
       else ["--disable-multilib"])
     ++ lib.optional (!enableShared) "--disable-shared"
     ++ [
diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
index 66af8c4a4cc7..6794cbfcedfc 100644
--- a/pkgs/development/compilers/gcc/common/platform-flags.nix
+++ b/pkgs/development/compilers/gcc/common/platform-flags.nix
@@ -8,7 +8,7 @@ in lib.concatLists [
   (lib.optional (p ? cpu) "--with-cpu=${p.cpu}")
   (lib.optional (p ? abi) "--with-abi=${p.abi}")
   (lib.optional (p ? fpu) "--with-fpu=${p.fpu}")
-  (lib.optional (p ? float) "--with-float=${p.float}")
+  (lib.optional (!targetPlatform.gcc.enableMultilib or false && (p ? float)) "--with-float=${p.float}") # --with-multilib-list conflicts with --with-float
   (lib.optional (p ? mode) "--with-mode=${p.mode}")
   (lib.optional
     (let tp = targetPlatform; in tp.isPower && tp.libc == "glibc" && tp.is64bit && tp.isLittleEndian)
