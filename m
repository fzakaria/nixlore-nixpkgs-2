From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] haskellPackages.arion-compose: backport via frozen package set
Date: Sat, 18 Sep 2021 11:08:45 +0000
Message-ID: <138407.patch.ad1f64447d78@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407/commits/ad1f64447d782d02474793113ac612aab15cca81
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/arion/arion-compose.nix    | 27 -----------------
 .../frozen-packages.yaml                      |  2 +-
 .../haskell-modules/hackage-packages.nix      | 30 -------------------
 .../haskell-modules/non-hackage-packages.nix  |  4 ---
 4 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/arion/arion-compose.nix

diff --git a/pkgs/applications/virtualization/arion/arion-compose.nix b/pkgs/applications/virtualization/arion/arion-compose.nix
deleted file mode 100644
index d36425f9250e..000000000000
--- a/pkgs/applications/virtualization/arion/arion-compose.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ mkDerivation, aeson, aeson-pretty, async, base, bytestring
-, directory, hspec, lens, lens-aeson, lib, optparse-applicative
-, process, protolude, QuickCheck, temporary, text, unix
-}:
-mkDerivation {
-  pname = "arion-compose";
-  version = "0.1.3.0";
-  sha256 = "9e18448f8489303f0d9fee020ad1ceb896f4e71eedb537c0c0ef0f1f3ade80df";
-  isLibrary = true;
-  isExecutable = true;
-  enableSeparateDataOutput = true;
-  libraryHaskellDepends = [
-    aeson aeson-pretty async base bytestring directory lens lens-aeson
-    process protolude temporary text unix
-  ];
-  executableHaskellDepends = [
-    aeson aeson-pretty async base bytestring directory lens lens-aeson
-    optparse-applicative process protolude temporary text unix
-  ];
-  testHaskellDepends = [
-    aeson aeson-pretty async base bytestring directory hspec lens
-    lens-aeson process protolude QuickCheck temporary text unix
-  ];
-  homepage = "https://github.com/hercules-ci/arion#readme";
-  description = "Run docker-compose with help from Nix/NixOS";
-  license = lib.licenses.asl20;
-}
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
index 392673d13b9d..f23abc4fd0b6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
@@ -1872,7 +1872,7 @@ default-package-overrides:
 - arguedit == 0.1.0.1
 - ariadne == 0.1.2.3
 - arion == 0.1.0.8
-- arion-compose == 0.1.2.0
+- arion-compose == 0.1.3.0
 - arith-encode == 1.0.2
 - arithmatic == 0.1.0.3
 - arithmetic == 1.6
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d676f096978f..1ce48c406d50 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -34237,35 +34237,6 @@ self: {
      }) {};
 
   "arion-compose" = callPackage
-    ({ mkDerivation, aeson, aeson-pretty, async, base, bytestring
-     , directory, hspec, lens, lens-aeson, optparse-applicative, process
-     , protolude, QuickCheck, temporary, text, unix
-     }:
-     mkDerivation {
-       pname = "arion-compose";
-       version = "0.1.2.0";
-       sha256 = "1vginzc90xl8fs1pr9qvw7fjj207vjb1k3rxa341hq7q5pri2y3d";
-       isLibrary = true;
-       isExecutable = true;
-       enableSeparateDataOutput = true;
-       libraryHaskellDepends = [
-         aeson aeson-pretty async base bytestring directory lens lens-aeson
-         process protolude temporary text unix
-       ];
-       executableHaskellDepends = [
-         aeson aeson-pretty async base bytestring directory lens lens-aeson
-         optparse-applicative process protolude temporary text unix
-       ];
-       testHaskellDepends = [
-         aeson aeson-pretty async base bytestring directory hspec lens
-         lens-aeson process protolude QuickCheck temporary text unix
-       ];
-       description = "Run docker-compose with help from Nix/NixOS";
-       license = lib.licenses.asl20;
-       maintainers = with lib.maintainers; [ roberth ];
-     }) {};
-
-  "arion-compose_0_1_3_0" = callPackage
     ({ mkDerivation, aeson, aeson-pretty, async, base, bytestring
      , directory, hspec, lens, lens-aeson, optparse-applicative, process
      , protolude, QuickCheck, temporary, text, unix
@@ -34291,7 +34262,6 @@ self: {
        ];
        description = "Run docker-compose with help from Nix/NixOS";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
        maintainers = with lib.maintainers; [ roberth ];
      }) {};
 
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index e8007a91d036..f893bf5e812b 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -43,10 +43,6 @@ self: super: {
 
   # This file overrides packages in `hackage-packages.nix`.
 
-  # Backport arion, to support Podman instead of Docker, for those who need NixOS-based containers.
-  # Generated with:
-  # nix-shell -I nixpkgs=$PWD -p cabal-install -p cabal2nix --run 'cabal update; cabal2nix cabal://arion-compose > pkgs/applications/virtualization/arion/arion-compose.nix'
-  arion-compose = self.callPackage ../../applications/virtualization/arion/arion-compose.nix {};
   # cabal2nix cabal://ap-normalize-0.1.0.1
   ap-normalize = self.callPackage ../misc/haskell/ap-normalize {};
 
