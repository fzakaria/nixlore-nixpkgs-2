From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ben-nanonote: drop
Date: Thu, 09 Dec 2021 19:58:56 +0000
Message-ID: <149914.patch.cb7b02d7bda4@nixpkgs.nixlore.dev>
In-Reply-To: <149914@nixpkgs.nixlore.dev>
References: <149914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149914/commits/cb7b02d7bda48e470e496398c9b6bfa59c0c43cb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not evaluate for at least 2 years. The hardware is 12 years
old. MIPS is a dead horse. Let's focus on the important things.
---
 lib/systems/examples.nix         |  4 ----
 lib/systems/platforms.nix        | 10 ----------
 pkgs/top-level/all-packages.nix  |  2 +-
 pkgs/top-level/release-cross.nix |  1 -
 4 files changed, 1 insertion(+), 16 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index f2469f9bf7ff..264bccc63268 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -85,10 +85,6 @@ rec {
     config = "armv5tel-unknown-linux-gnueabi";
   } // platforms.pogoplug4;
 
-  ben-nanonote = {
-    config = "mipsel-unknown-linux-uclibc";
-  } // platforms.ben_nanonote;
-
   fuloongminipc = {
     config = "mipsel-unknown-linux-gnu";
   } // platforms.fuloong2f_n32;
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index b2a8dbedef4f..d09dcb1727a1 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -394,16 +394,6 @@ rec {
   ## MIPS
   ##
 
-  ben_nanonote = {
-    linux-kernel = {
-      name = "ben_nanonote";
-    };
-    gcc = {
-      arch = "mips32";
-      float = "soft";
-    };
-  };
-
   fuloong2f_n32 = {
     linux-kernel = {
       name = "fuloong2f_n32";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 337b830a3485..bd5ac573501c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10982,7 +10982,7 @@ with pkgs;
   xbursttools = callPackage ../tools/misc/xburst-tools {
     # It needs a cross compiler for mipsel to build the firmware it will
     # load into the Ben Nanonote
-    gccCross = pkgsCross.ben-nanonote.buildPackages.gccCrossStageStatic;
+    gccCross = pkgsCross.fuloongminipc.buildPackages.gccCrossStageStatic;
     autoconf = buildPackages.autoconf269;
   };
 
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 205558d666a1..2a73c256113a 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -136,7 +136,6 @@ in
 
   /* Linux on mipsel */
   fuloongminipc = mapTestOnCross lib.systems.examples.fuloongminipc linuxCommon;
-  ben-nanonote = mapTestOnCross lib.systems.examples.ben-nanonote linuxCommon;
 
   /* Javacript */
   ghcjs = mapTestOnCross lib.systems.examples.ghcjs {
