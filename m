From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: Add enableFramePointer option
Date: Tue, 14 Feb 2023 17:13:56 +0000
Message-ID: <216341.patch.2a9723fb5619@nixpkgs.nixlore.dev>
In-Reply-To: <216341@nixpkgs.nixlore.dev>
References: <216341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216341/commits/2a9723fb56193bcf7e501e1659fe3249647e911a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC started enabling -fomit-frame-pointer by default in 4.6 for -O1 and
higher.
See https://gcc.gnu.org/onlinedocs/gcc-4.9.2/gcc/Optimize-Options.html

Compiling with -fomit-frame-pointer can make certain debugging and
profiling tasks more complicated and inaccurate. Therefore it might be
desirable to compile certain programs with -fno-omit-frame-pointer.

Using the configure flag --enable-frame-pointer, the default of GCC
prior to 4.6 is reverted and it will not omit the frame pointer by
default. This allows compilation of frame pointer-enabled packages without
intrusive fiddling with compile flags.
---
 pkgs/development/compilers/gcc/10/default.nix             | 2 ++
 pkgs/development/compilers/gcc/11/default.nix             | 2 ++
 pkgs/development/compilers/gcc/12/default.nix             | 2 ++
 pkgs/development/compilers/gcc/4.8/default.nix            | 2 ++
 pkgs/development/compilers/gcc/4.9/default.nix            | 2 ++
 pkgs/development/compilers/gcc/6/default.nix              | 2 ++
 pkgs/development/compilers/gcc/7/default.nix              | 2 ++
 pkgs/development/compilers/gcc/8/default.nix              | 2 ++
 pkgs/development/compilers/gcc/9/default.nix              | 2 ++
 pkgs/development/compilers/gcc/common/configure-flags.nix | 7 +++++++
 10 files changed, 25 insertions(+)

diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index abe6d92cd0a6..1e8debb5318c 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -19,6 +19,7 @@
 , gnatboot ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, eanbleFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -102,6 +103,7 @@ let majorVersion = "10";
         buildPackages
         cloog
         crossStageStatic
+        eanbleFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index 1c6b7326c074..df383970a112 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -19,6 +19,7 @@
 , gnatboot ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -111,6 +112,7 @@ let majorVersion = "11";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index f0bdafd8c208..111f1dac3842 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -20,6 +20,7 @@
 , gnatboot ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -142,6 +143,7 @@ let majorVersion = "12";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 7e6d4eb12239..6608d0b84ed1 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -23,6 +23,7 @@
 , x11Support ? langJava
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -135,6 +136,7 @@ let majorVersion = "4";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
index 4ea63d7c12e1..3b35797cf505 100644
--- a/pkgs/development/compilers/gcc/4.9/default.nix
+++ b/pkgs/development/compilers/gcc/4.9/default.nix
@@ -23,6 +23,7 @@
 , x11Support ? langJava
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -151,6 +152,7 @@ let majorVersion = "4";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index 039293dd86e4..e3e2689936ed 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -26,6 +26,7 @@
 , x11Support ? langJava
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -139,6 +140,7 @@ let majorVersion = "6";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
index a02d1b6d2795..c33291321734 100644
--- a/pkgs/development/compilers/gcc/7/default.nix
+++ b/pkgs/development/compilers/gcc/7/default.nix
@@ -16,6 +16,7 @@
 , zlib ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -110,6 +111,7 @@ let majorVersion = "7";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index b7e70f39471e..dd6619eb9176 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -16,6 +16,7 @@
 , zlib ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -92,6 +93,7 @@ let majorVersion = "8";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 484c89c0e902..eba6d5c72383 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -19,6 +19,7 @@
 , gnatboot ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableFramePointer ? false
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -103,6 +104,7 @@ let majorVersion = "9";
         buildPackages
         cloog
         crossStageStatic
+        enableFramePointer
         enableLTO
         enableMultilib
         enablePlugin
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 78d13cb941e3..cc00bcd7d2c0 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -13,6 +13,11 @@
 , enablePlugin
 , enableShared
 
+# GCC 4.6 started to default to -fno-omit-frame-pointer on -O1 and higher
+# Set enableFramePointer to true in order to disable passing
+# -fomit-frame-pointer by default
+, enableFramePointer ? false
+
 , langC
 , langCC
 , langD ? false
@@ -167,6 +172,8 @@ let
       }"
     ]
 
+    ++ lib.optional enableFramePointer "--enable-frame-pointer"
+
     ++ (if (enableMultilib || targetPlatform.isAvr)
       then ["--enable-multilib" "--disable-libquadmath"]
       else ["--disable-multilib"])
