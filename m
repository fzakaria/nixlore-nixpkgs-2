From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] haskellPackages.cabal2nix: backport via frozen package set
Date: Sat, 18 Sep 2021 11:08:44 +0000
Message-ID: <138407.patch.70d0977369bc@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407/commits/70d0977369bc495f5348a9a8e43df9deee7a63b5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  5 +-
 .../frozen-packages.yaml                      |  2 +-
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 62 +++++++------------
 .../haskell-modules/non-hackage-packages.nix  |  6 --
 pkgs/development/misc/haskell/cabal2nix.nix   | 35 -----------
 .../misc/haskell/distribution-nixpkgs.nix     | 19 ------
 7 files changed, 28 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/development/misc/haskell/cabal2nix.nix
 delete mode 100644 pkgs/development/misc/haskell/distribution-nixpkgs.nix

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7561267aadfd..c8fa354228cc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -969,7 +969,10 @@ self: super: {
   hgettext = doJailbreak super.hgettext;
 
   # Generate shell completion.
-  cabal2nix = generateOptparseApplicativeCompletion "cabal2nix" super.cabal2nix;
+  cabal2nix = generateOptparseApplicativeCompletion "cabal2nix" (super.cabal2nix.override {
+    distribution-nixpkgs = self.distribution-nixpkgs_1_6_0;
+  });
+
   niv = generateOptparseApplicativeCompletion "niv" (super.niv.overrideScope (self: super: {
    # Needs override because of: https://github.com/nmattia/niv/issues/312
    optparse-applicative = self.optparse-applicative_0_15_1_0;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
index 712e0fc6fb29..392673d13b9d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
@@ -2795,7 +2795,7 @@ default-package-overrides:
 - cabal2doap == 0.2
 - cabal2ebuild == 0.0.15.9
 - cabal2ghci == 0.0.1.1
-- cabal2nix == 2.17.0
+- cabal2nix == 2.18.0
 - cabal2spec == 2.6.2
 - cabalQuery == 0.1.0.1
 - cabalg == 0.2.9
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 2b4f6b68d877..3139a2cc2130 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -116,6 +116,7 @@ extra-packages:
   - gi-gdkx11 == 3.0.11                 # 2021-05-07: For haskell-gi 0.25 without gtk4
   - ShellCheck == 0.7.1                 # 2021-05-09: haskell-ci 0.12.1 pins this version
   - Cabal == 3.4.0.0
+  - distribution-nixpkgs == 1.6.0
 
 package-maintainers:
   abbradar:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2895a83dd10c..d676f096978f 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -52426,45 +52426,6 @@ self: {
      }) {};
 
   "cabal2nix" = callPackage
-    ({ mkDerivation, aeson, ansi-wl-pprint, base, bytestring, Cabal
-     , containers, deepseq, directory, distribution-nixpkgs, filepath
-     , hackage-db, hopenssl, hpack, language-nix, lens, monad-par
-     , monad-par-extras, mtl, optparse-applicative, pretty, process
-     , split, tasty, tasty-golden, text, time, transformers, yaml
-     }:
-     mkDerivation {
-       pname = "cabal2nix";
-       version = "2.17.0";
-       sha256 = "0y91agkhgpzzaf9l7l1h7x516iryj8z2vk1in1h7pyjlxaiak6lm";
-       revision = "2";
-       editedCabalFile = "05lb28s4l4c1s6jv1zaqpm9mwx5r4gm113akzq9xr1w5447vw2c3";
-       isLibrary = true;
-       isExecutable = true;
-       libraryHaskellDepends = [
-         aeson ansi-wl-pprint base bytestring Cabal containers deepseq
-         directory distribution-nixpkgs filepath hackage-db hopenssl hpack
-         language-nix lens optparse-applicative pretty process split text
-         time transformers yaml
-       ];
-       executableHaskellDepends = [
-         aeson base bytestring Cabal containers directory
-         distribution-nixpkgs filepath hopenssl language-nix lens monad-par
-         monad-par-extras mtl optparse-applicative pretty
-       ];
-       testHaskellDepends = [
-         base Cabal containers directory filepath language-nix lens pretty
-         process tasty tasty-golden
-       ];
-       preCheck = ''
-         export PATH="$PWD/dist/build/cabal2nix:$PATH"
-         export HOME="$TMPDIR/home"
-       '';
-       description = "Convert Cabal files into Nix build instructions";
-       license = lib.licenses.bsd3;
-       maintainers = with lib.maintainers; [ peti ];
-     }) {};
-
-  "cabal2nix_2_18_0" = callPackage
     ({ mkDerivation, aeson, ansi-wl-pprint, base, bytestring, Cabal
      , containers, deepseq, directory, distribution-nixpkgs, filepath
      , hackage-db, hopenssl, hpack, language-nix, lens, monad-par
@@ -52498,7 +52459,6 @@ self: {
        '';
        description = "Convert Cabal files into Nix build instructions";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = with lib.maintainers; [ peti ];
      }) {};
 
@@ -82967,6 +82927,28 @@ self: {
        maintainers = with lib.maintainers; [ peti ];
      }) {};
 
+  "distribution-nixpkgs_1_6_0" = callPackage
+    ({ mkDerivation, aeson, base, bytestring, Cabal, containers
+     , deepseq, hspec, language-nix, lens, pretty, process, split
+     }:
+     mkDerivation {
+       pname = "distribution-nixpkgs";
+       version = "1.6.0";
+       sha256 = "0m1kw3wy0n611487qhskldivrxmkh7m5bkzib44d8n0qfg5lv06i";
+       revision = "1";
+       editedCabalFile = "0j35y7ws7rbc68vkmyvpa4m2dyfpzpzzvm4lv7h6r7x34w331dgg";
+       enableSeparateDataOutput = true;
+       libraryHaskellDepends = [
+         aeson base bytestring Cabal containers deepseq language-nix lens
+         pretty process split
+       ];
+       testHaskellDepends = [ base deepseq hspec lens ];
+       description = "Types and functions to manipulate the Nixpkgs distribution";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       maintainers = with lib.maintainers; [ peti ];
+     }) {};
+
   "distribution-nixpkgs_1_6_1" = callPackage
     ({ mkDerivation, aeson, base, bytestring, Cabal, containers
      , deepseq, hspec, language-nix, lens, pretty, process, split
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index 56ad1b8c25fe..e8007a91d036 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -49,11 +49,5 @@ self: super: {
   arion-compose = self.callPackage ../../applications/virtualization/arion/arion-compose.nix {};
   # cabal2nix cabal://ap-normalize-0.1.0.1
   ap-normalize = self.callPackage ../misc/haskell/ap-normalize {};
-  # cabal2nix cabal://distribution-nixpkgs
-  distribution-nixpkgs_1_6_0 = self.callPackage ../misc/haskell/distribution-nixpkgs.nix {};
-  # cabal2nix cabal://cabal2nix-2.18.0
-  cabal2nix = self.callPackage ../misc/haskell/cabal2nix.nix {
-    distribution-nixpkgs = self.distribution-nixpkgs_1_6_0;
-  };
 
 }
diff --git a/pkgs/development/misc/haskell/cabal2nix.nix b/pkgs/development/misc/haskell/cabal2nix.nix
deleted file mode 100644
index 05a621856d0e..000000000000
--- a/pkgs/development/misc/haskell/cabal2nix.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ mkDerivation, aeson, ansi-wl-pprint, base, bytestring, Cabal
-, containers, deepseq, directory, distribution-nixpkgs, filepath
-, hackage-db, hopenssl, hpack, language-nix, lens, lib, monad-par
-, monad-par-extras, mtl, optparse-applicative, pretty, process
-, split, tasty, tasty-golden, text, time, transformers, yaml
-}:
-mkDerivation {
-  pname = "cabal2nix";
-  version = "2.18.0";
-  sha256 = "4b90602dc0878c2e4a3e7def2c2ae0e99782b2f0d53d8e3914adaa43038b1f86";
-  isLibrary = true;
-  isExecutable = true;
-  libraryHaskellDepends = [
-    aeson ansi-wl-pprint base bytestring Cabal containers deepseq
-    directory distribution-nixpkgs filepath hackage-db hopenssl hpack
-    language-nix lens optparse-applicative pretty process split text
-    time transformers yaml
-  ];
-  executableHaskellDepends = [
-    aeson base bytestring Cabal containers directory
-    distribution-nixpkgs filepath hopenssl language-nix lens monad-par
-    monad-par-extras mtl optparse-applicative pretty
-  ];
-  testHaskellDepends = [
-    base Cabal containers directory filepath language-nix lens pretty
-    process tasty tasty-golden
-  ];
-  preCheck = ''
-    export PATH="$PWD/dist/build/cabal2nix:$PATH"
-    export HOME="$TMPDIR/home"
-  '';
-  homepage = "https://github.com/nixos/cabal2nix#readme";
-  description = "Convert Cabal files into Nix build instructions";
-  license = lib.licenses.bsd3;
-}
diff --git a/pkgs/development/misc/haskell/distribution-nixpkgs.nix b/pkgs/development/misc/haskell/distribution-nixpkgs.nix
deleted file mode 100644
index 92b2b89b2c6f..000000000000
--- a/pkgs/development/misc/haskell/distribution-nixpkgs.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ mkDerivation, aeson, base, bytestring, Cabal, containers, deepseq
-, hspec, language-nix, lens, lib, pretty, process, split
-}:
-mkDerivation {
-  pname = "distribution-nixpkgs";
-  version = "1.6.0";
-  sha256 = "d1804dcb731858d40859f1cf55ea81b3f6bc63a353437c1009c158e0f9e03354";
-  revision = "1";
-  editedCabalFile = "0j35y7ws7rbc68vkmyvpa4m2dyfpzpzzvm4lv7h6r7x34w331dgg";
-  enableSeparateDataOutput = true;
-  libraryHaskellDepends = [
-    aeson base bytestring Cabal containers deepseq language-nix lens
-    pretty process split
-  ];
-  testHaskellDepends = [ base deepseq hspec lens ];
-  homepage = "https://github.com/NixOS/distribution-nixpkgs";
-  description = "Types and functions to manipulate the Nixpkgs distribution";
-  license = lib.licenses.bsd3;
-}
