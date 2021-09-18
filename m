From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] haskellPackages.ap-normalize: backport via frozen package set
Date: Sat, 18 Sep 2021 11:08:46 +0000
Message-ID: <138407.patch.50418481ac8f@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407/commits/50418481ac8f7fc80f2c8ae370f9d18baa901a1d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/frozen-packages.yaml  |  2 +-
 .../haskell-modules/hackage-packages.nix            | 13 -------------
 .../haskell-modules/non-hackage-packages.nix        |  9 ---------
 .../misc/haskell/ap-normalize/default.nix           | 10 ----------
 4 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/misc/haskell/ap-normalize/default.nix

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
index f23abc4fd0b6..c0004537ea5f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
@@ -1780,7 +1780,7 @@ default-package-overrides:
 - aop-prelude == 0.4.0.0
 - aos-signature == 0.1.1
 - aosd == 0.2.2
-- ap-normalize == 0.1.0.0
+- ap-normalize == 0.1.0.1
 - ap-reflect == 0.3
 - apache-md5 == 0.6.1.4
 - apart == 0.1.3
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1ce48c406d50..546077f90f39 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -32285,18 +32285,6 @@ self: {
      }) {inherit (pkgs) libaosd;};
 
   "ap-normalize" = callPackage
-    ({ mkDerivation, base, inspection-testing, transformers }:
-     mkDerivation {
-       pname = "ap-normalize";
-       version = "0.1.0.0";
-       sha256 = "0iqfilamnp0k170af7sw0ydn0cmba7ab06yinkl8vfppf583a4la";
-       libraryHaskellDepends = [ base ];
-       testHaskellDepends = [ base inspection-testing transformers ];
-       description = "Self-normalizing applicative expressions";
-       license = lib.licenses.mit;
-     }) {};
-
-  "ap-normalize_0_1_0_1" = callPackage
     ({ mkDerivation, base, inspection-testing, transformers }:
      mkDerivation {
        pname = "ap-normalize";
@@ -32306,7 +32294,6 @@ self: {
        testHaskellDepends = [ base inspection-testing transformers ];
        description = "Self-normalizing applicative expressions";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ap-reflect" = callPackage
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index f893bf5e812b..5b6bcc82d614 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -37,13 +37,4 @@ self: super: {
   # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
   hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
 
-  #
-  # Backports
-  #
-
-  # This file overrides packages in `hackage-packages.nix`.
-
-  # cabal2nix cabal://ap-normalize-0.1.0.1
-  ap-normalize = self.callPackage ../misc/haskell/ap-normalize {};
-
 }
diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
deleted file mode 100644
index 4854be301868..000000000000
--- a/pkgs/development/misc/haskell/ap-normalize/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ mkDerivation, base, inspection-testing, lib, transformers }:
-mkDerivation {
-  pname = "ap-normalize";
-  version = "0.1.0.1";
-  sha256 = "820613b12ce759c8c8a254c78a0e4c474b2cd4cfd08fc0c1d4d5584c58ff2288";
-  libraryHaskellDepends = [ base ];
-  testHaskellDepends = [ base inspection-testing transformers ];
-  description = "Self-normalizing applicative expressions";
-  license = lib.licenses.mit;
-}
