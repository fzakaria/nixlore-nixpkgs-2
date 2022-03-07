From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] haskellPackages.linear-base: work around upstream's broken Setup.hs
Date: Mon, 07 Mar 2022 20:15:27 +0000
Message-ID: <163203.patch.600b5f43f006@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/600b5f43f006faf8ee3671d8fe49a533bfea1e39
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With GHC 9.0.2 being the default, it's about time this package worked.
---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 .../configuration-hackage2nix/broken.yaml              |  1 -
 pkgs/development/haskell-modules/hackage-packages.nix  |  2 --
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4c533d6e18d2..c535e9068ed8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2167,4 +2167,14 @@ self: super: {
     })
   ] super.hie-bios;
 
+  # Ships a custom cabal-doctest Setup.hs in the release tarball, but the actual
+  # test suite is commented out, so the required dependency is missing naturally.
+  # We need to use a default Setup.hs instead. Current master doesn't exhibit
+  # this anymore, so this override should be fine to remove once the assert fires.
+  linear-base = assert super.linear-base.version == "0.1.0"; overrideCabal (drv: {
+    preCompileBuildDriver = drv.preCompileBuildDriver or "" + ''
+      rm Setup.hs
+    '';
+  }) super.linear-base;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 7e1073f4a75f..35e397cf15dc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2900,7 +2900,6 @@ broken-packages:
   - linden
   - linear-accelerate
   - linear-algebra-cblas
-  - linear-base
   - linear-code
   - linear-generics
   - linear-maps
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 946271267e23..963e41987e0f 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -168453,8 +168453,6 @@ self: {
        ];
        description = "Standard library for linear types";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "linear-circuit" = callPackage
