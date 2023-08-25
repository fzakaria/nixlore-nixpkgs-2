From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stdenv: remove selfBuild parameter
Date: Fri, 25 Aug 2023 05:50:11 +0000
Message-ID: <251299.patch.7e6bbdef7fe6@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299/commits/7e6bbdef7fe607bdfca401eff805a4659f88b68a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite difficult to understand what this `selfBuild` parameter
is signaling, but it turns out to simply indicate which stages have
any kind of cross compilation (i.e. either build!=host or
host!=target).

Let's check that condition directly for greater clarity.
---
 pkgs/stdenv/booter.nix        | 4 ++--
 pkgs/stdenv/cross/default.nix | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 64797dc2d4153..5fa481b019342 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -98,8 +98,8 @@ stageFuns: let
     thisStage =
       if args.__raw or false
       then args'
-      else allPackages ((builtins.removeAttrs args' ["selfBuild"]) // {
-        actuallySplice = !(args.selfBuild or true);
+      else allPackages (args' // {
+        actuallySplice = thisStage.stdenv.buildPlatform != thisStage.stdenv.targetPlatform;
         adjacentPackages = rec {
           pkgsBuildBuild = prevStage.buildPackages;
           pkgsBuildHost = prevStage;
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cf6a55fec208c..dac6d1241b363 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -24,7 +24,6 @@ in lib.init bootStages ++ [
   # Build tool Packages
   (vanillaPackages: {
     inherit config overlays;
-    selfBuild = false;
     stdenv =
       assert vanillaPackages.stdenv.buildPlatform == localSystem;
       assert vanillaPackages.stdenv.hostPlatform == localSystem;
@@ -43,7 +42,6 @@ in lib.init bootStages ++ [
   in {
     inherit config;
     overlays = overlays ++ crossOverlays;
-    selfBuild = false;
     stdenv = adaptStdenv (buildPackages.stdenv.override (old: rec {
       buildPlatform = localSystem;
       hostPlatform = crossSystem;
