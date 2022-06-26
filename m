From: "RudraveerMandal" <magphigaming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Tried to fix hspec dependency hell
Date: Sun, 26 Jun 2022 08:14:44 +0000
Message-ID: <179164.patch.5fc8500eaac5@nixpkgs.nixlore.dev>
In-Reply-To: <179164@nixpkgs.nixlore.dev>
References: <179164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179164/commits/5fc8500eaac5e9c12673e7e5758f63341d73869a
X-GitHub-Login: RudraveerMandal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 11 +++++------
 .../haskell-modules/hackage-packages.nix        | 17 +++++++++++------
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 88ad688b9def..f902e354da00 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11088,6 +11088,11 @@
     githubId = 61306;
     name = "Rene Treffer";
   };
+  rudraveermandal = {
+    name = "Rudraveer Mandal";
+    email = "0xrudraveermandal@gmail.com";
+    github = "RudraveerMandal";
+  };
   rushmorem = {
     email = "rushmore@webenchanter.com";
     github = "rushmorem";
@@ -14062,12 +14067,6 @@
     githubId = 687198;
     name = "Yuri Aisaka";
   };
-  yurkobb = {
-    name = "Yury Bulka";
-    email = "setthemfree@privacyrequired.com";
-    github = "yurkobb";
-    githubId = 479389;
-  };
   yurrriq = {
     email = "eric@ericb.me";
     github = "yurrriq";
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 914a9c6337e9..e5ef8f8c1334 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -121303,17 +121303,17 @@ self: {
          array base bytestring containers deepseq directory exceptions
          filepath ghc ghc-boot ghc-paths haddock-library mtl parsec
          transformers xhtml
-       ];
+];
        testHaskellDepends = [
          array base bytestring containers deepseq directory exceptions
          filepath ghc ghc-boot ghc-paths haddock-library hspec mtl parsec
          QuickCheck transformers xhtml
-       ];
+];
        testToolDepends = [ hspec-discover ];
        description = "A documentation-generation tool for Haskell libraries";
        license = lib.licenses.bsd2;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
+       broken = true; 
      }) {};
 
   "haddock-cheatsheet" = callPackage
@@ -146884,7 +146884,7 @@ self: {
      }) {};
 
   "hspec_2_7_10" = callPackage
-    ({ mkDerivation, base, hspec-core, hspec-discover
+    ({ mkDerivation, base, hspec-core_2_7_10, hspec-discover_2_7_10
      , hspec-expectations, QuickCheck
      }:
      mkDerivation {
@@ -146897,6 +146897,7 @@ self: {
        description = "A Testing Framework for Haskell";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "hspec" = callPackage
@@ -146912,10 +146913,11 @@ self: {
        ];
        description = "A Testing Framework for Haskell";
        license = lib.licenses.mit;
+       maintainers = [ lib.maintainers.rudraveermandal ];
      }) {};
 
   "hspec_2_10_0" = callPackage
-    ({ mkDerivation, base, hspec-core, hspec-discover
+    ({ mkDerivation, base, hspec-core_2_10_0, hspec-discover_2_10_0
      , hspec-expectations, QuickCheck
      }:
      mkDerivation {
@@ -146923,11 +146925,12 @@ self: {
        version = "2.10.0";
        sha256 = "1l440vdlm7q8rzjz0kqw688l159qiplfgsvhz81snqgn1ja5wk4m";
        libraryHaskellDepends = [
-         base hspec-core hspec-discover hspec-expectations QuickCheck
+         base hspec-expectations QuickCheck hspec-core hspec-discover
        ];
        description = "A Testing Framework for Haskell";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "hspec-attoparsec" = callPackage
@@ -171740,6 +171743,7 @@ self: {
        license = "GPL";
        hydraPlatforms = lib.platforms.none;
        mainProgram = "leksah";
+       broken = true;
      }) {inherit (pkgs) gtk3;};
 
   "leksah-server" = callPackage
@@ -171778,6 +171782,7 @@ self: {
        description = "Metadata collection for leksah";
        license = "GPL";
        hydraPlatforms = lib.platforms.none;
+       maintainers = [ lib.maintainers.rudraveermandal ];
      }) {};
 
   "lendingclub" = callPackage
