From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stdenv: pass actuallySplice explicitly
Date: Fri, 25 Aug 2023 05:50:10 +0000
Message-ID: <251299.patch.eda7de002786@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299/commits/eda7de0027869433a4966b1e4204d2d415bd7c4f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, stdenv used `adjacentPackages==null` to signal that
`actuallySplice` should be `false`.  Let's pass it explicitly for
greater clarity.
---
 pkgs/stdenv/booter.nix   | 3 ++-
 pkgs/top-level/stage.nix | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 7fc1fa42b965c..64797dc2d4153 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -99,7 +99,8 @@ stageFuns: let
       if args.__raw or false
       then args'
       else allPackages ((builtins.removeAttrs args' ["selfBuild"]) // {
-        adjacentPackages = if args.selfBuild or true then null else rec {
+        actuallySplice = !(args.selfBuild or true);
+        adjacentPackages = rec {
           pkgsBuildBuild = prevStage.buildPackages;
           pkgsBuildHost = prevStage;
           pkgsBuildTarget =
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 1f37bbb70bda6..064337208304e 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -45,6 +45,7 @@ in
   # avoid expensive splicing. `pkgsHostTarget` is skipped because it is always
   # defined as the current stage.
   adjacentPackages
+, actuallySplice
 
 , # The standard environment to use for building packages.
   stdenv
@@ -117,7 +118,7 @@ let
 
   stdenvBootstappingAndPlatforms = self: super: let
     withFallback = thisPkgs:
-      (if adjacentPackages == null then self else thisPkgs)
+      (if actuallySplice then thisPkgs else self)
       // { recurseForDerivations = false; };
   in {
     # Here are package sets of from related stages. They are all in the form
@@ -145,7 +146,7 @@ let
     inherit stdenv;
   };
 
-  splice = self: super: import ./splice.nix lib self (adjacentPackages != null);
+  splice = self: super: import ./splice.nix lib self actuallySplice;
 
   allPackages = self: super:
     let res = import ./all-packages.nix
