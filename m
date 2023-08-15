From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gccWithoutTargetLibc: inline let-binding for libcCross1
Date: Tue, 15 Aug 2023 08:58:00 +0000
Message-ID: <249301.patch.6018a0129f8a@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/6018a0129f8aac47671ac8eada96df40af59346a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is stylistic; this code has been inherited from quite a long
time ago, and I never understood what the `1` meant.  Let's just use
`binutilsNoLibc.libc`, which is what `libcCross1` is defined to be,
instead.
---
 pkgs/top-level/all-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7d2d9449787..ed2b7de4f65b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15700,9 +15700,8 @@ with pkgs;
 
   # The GCC used to build libc for the target platform. Normal gccs will be
   # built with, and use, that cross-compiled libc.
-  gccWithoutTargetLibc = assert stdenv.targetPlatform != stdenv.hostPlatform; let
-    libcCross1 = binutilsNoLibc.libc;
-    in wrapCCWith {
+  gccWithoutTargetLibc = assert stdenv.targetPlatform != stdenv.hostPlatform;
+    wrapCCWith {
       cc = gccFun {
         # copy-pasted
         inherit noSysDirs;
@@ -15714,7 +15713,7 @@ with pkgs;
 
         withoutTargetLibc = true;
         langCC = false;
-        libcCross = libcCross1;
+        libcCross = binutilsNoLibc.libc;
         targetPackages.stdenv.cc.bintools = binutilsNoLibc;
         enableShared =
           stdenv.targetPlatform.hasSharedLibraries
@@ -15726,7 +15725,7 @@ with pkgs;
         ;
       };
       bintools = binutilsNoLibc;
-      libc = libcCross1;
+      libc = binutilsNoLibc.libc;
       extraPackages = [];
   };
 
