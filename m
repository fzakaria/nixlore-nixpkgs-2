From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] stdenv: pass bootstrapFiles more elegantly
Date: Wed, 13 Oct 2021 03:39:07 +0000
Message-ID: <141448.patch.3e84ebc84586@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/3e84ebc845860d84898d4c5d1d566d9d9f8ddee1
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix   | 2 +-
 pkgs/stdenv/custom/default.nix  | 2 +-
 pkgs/stdenv/darwin/default.nix  | 2 ++
 pkgs/stdenv/default.nix         | 2 +-
 pkgs/stdenv/freebsd/default.nix | 2 +-
 pkgs/stdenv/linux/default.nix   | 3 ++-
 pkgs/stdenv/native/default.nix  | 2 +-
 pkgs/top-level/default.nix      | 9 +++------
 8 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index b73b54c078a0..61bdfb6e31db 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], ...
 }:
 
 let
diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index 1bb978a93bdf..e2a61c4b89af 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], ...
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 81313fb390ec..8c5beaf5b1c3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -34,6 +34,8 @@
       cpio = fetch { file = "cpio"; sha256 = "sha256-SWkwvLaFyV44kLKL2nx720SvcL4ej/p2V/bX3uqAGO0="; };
       tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "sha256-b65dXbIm6o6s6U8tAiGpR6SMfvfn/VFcZgTHBetJZis="; executable = false; };
     }
+
+, ...
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 3358f016f049..c085bcd44058 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -7,7 +7,7 @@
 { # Args just for stdenvs' usage
   lib
   # Args to pass on to the pkgset builder, too
-, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], ...
 } @ args:
 
 let
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index efffd1c468b7..81533f8d7179 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], ...
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 9e980590f040..6575d5303545 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -39,7 +39,8 @@
   files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
     else (abort "unsupported platform for the pure Linux stdenv"));
   in files
-}:
+
+, ... }:
 
 assert crossSystem == localSystem;
 
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index a4c26c549cd4..134ae49af600 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -1,5 +1,5 @@
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? [], bootstrapFiles ? null
+, localSystem, crossSystem, config, overlays, crossOverlays ? [], ...
 }:
 
 assert crossSystem == localSystem;
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 1b3d7309d22e..3728312ce11f 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -38,9 +38,6 @@
   # list it returns.
   stdenvStages ? import ../stdenv
 
-, # The bootstrap files (binary "seeds") used to bootstrap stdenv
-  bootstrapFiles ? null
-
 , # Ignore unexpected args.
   ...
 } @ args:
@@ -118,9 +115,9 @@ in let
 
   boot = import ../stdenv/booter.nix { inherit lib allPackages; };
 
-  stages = stdenvStages {
-    inherit lib localSystem crossSystem config overlays crossOverlays bootstrapFiles;
-  };
+  stages = stdenvStages (args // {
+    inherit lib localSystem crossSystem config overlays crossOverlays;
+  });
 
   pkgs = boot stages;
 
