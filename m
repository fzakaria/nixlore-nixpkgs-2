From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] haskell.packages.ghc8107.purescript-*st: mark as broken
Date: Sun, 20 Nov 2022 08:35:55 +0000
Message-ID: <202022.patch.d3b5468d9ada@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/d3b5468d9adaa31dbe5f8b2f5f89117ff28dfe08
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are not really used by anything anymore (except dovetail
which has not been working (ever?)). As they now choke on the
base-compat version we ship, we'll mark them as broken.
---
 .../haskell-modules/configuration-common.nix  | 19 -------------------
 .../configuration-hackage2nix/broken.yaml     |  2 ++
 .../haskell-modules/hackage-packages.nix      |  4 ++++
 pkgs/top-level/release-haskell.nix            |  6 ------
 4 files changed, 6 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d65abaae75b4..5a2c3d9bf338 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2571,21 +2571,6 @@ self: super: {
     # https://github.com/erikd/language-javascript/issues/131
     language-javascript = self.language-javascript_0_7_0_0;
   };
-
-  # Don't support GHC >= 9.0 yet and need aeson 1.5.*
-  purescriptStOverride = drv:
-    let
-      overlayed = drv.overrideScope (
-        lib.composeExtensions
-          purescriptOverlay
-          (self: super: {
-            aeson = self.aeson_1_5_6_0;
-          })
-      );
-    in
-    if lib.versionAtLeast self.ghc.version "9.0"
-    then dontDistribute (markBroken overlayed)
-    else overlayed;
 in {
   purescript =
     lib.pipe
@@ -2606,10 +2591,6 @@ in {
         doDistribute
       ]);
 
-  purescript-cst = purescriptStOverride super.purescript-cst;
-
-  purescript-ast = purescriptStOverride super.purescript-ast;
-
   purenix = super.purenix.overrideScope purescriptOverlay;
 
   # 2022-11-05: https://github.com/ysangkok/haskell-tzdata/issues/3
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 59ea7444cc6c..e5cebc742189 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4118,6 +4118,8 @@ broken-packages:
   - pure-io
   - pure-priority-queue
   - purescript
+  - purescript-ast
+  - purescript-cst
   - purescript-tsd-gen
   - pure-zlib
   - pushbullet
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c5b2400cff3d..7f64e4f037b8 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -230122,6 +230122,8 @@ self: {
        ];
        description = "PureScript Programming Language Abstract Syntax Tree";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "purescript-bridge" = callPackage
@@ -230179,6 +230181,8 @@ self: {
        libraryToolDepends = [ happy ];
        description = "PureScript Programming Language Concrete Syntax Tree";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "purescript-iso" = callPackage
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 5f18d36f29f0..caa64c579d56 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -403,12 +403,6 @@ let
         compilerNames.ghc924
         compilerNames.ghc925
       ];
-      purescript-cst = [
-        compilerNames.ghc8107
-      ];
-      purescript-ast = [
-        compilerNames.ghc8107
-      ];
     })
     {
       mergeable = pkgs.releaseTools.aggregate {
