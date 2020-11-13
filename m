From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] haskellPackages.neuron: Fix build
Date: Fri, 13 Nov 2020 21:09:16 +0000
Message-ID: <103740.patch.4e5914ee2583@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/4e5914ee258330f93c3461bb2c5d229ef30b205b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps aeson-gadt-th, which will be pulled in by the hackage update
this night anyways.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 pkgs/development/haskell-modules/hackage-packages.nix     | 4 ++--
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2691631ee220..d2fcb4adc09b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1463,10 +1463,6 @@ self: super: {
   # aeson bound out of sync
   rib-core = doJailbreak super.rib-core;
 
-  # 2020-11-18: https://github.com/obsidiansystems/aeson-gadt-th/issues/25
-  # Testsuite is broken
-  aeson-gadt-th = dontCheck super.aeson-gadt-th;
-
   # 2020-11-18: https://github.com/srid/neuron/issues/474
   # base upper bound is incompatible with ghc 8.10
   neuron = doJailbreak super.neuron;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7b571996f358..3fbd2a43f985 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -22664,8 +22664,8 @@ self: {
      }:
      mkDerivation {
        pname = "aeson-gadt-th";
-       version = "0.2.4";
-       sha256 = "0nl9p7q7bfggm7nk8jmqb53qzdr5qwgscpnxy4r7hjvmd4cx6nrm";
+       version = "0.2.5.0";
+       sha256 = "17csf7w0r6v8abmj9wx3fa830fmxif0mr3pgwxd63xhlrpv1hq72";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
