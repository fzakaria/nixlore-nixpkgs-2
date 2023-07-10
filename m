From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cabal-plan-bounds: Unbreak, add myself as maintainer
Date: Mon, 10 Jul 2023 07:57:52 +0000
Message-ID: <242609.patch.6fb7c460bab8@nixpkgs.nixlore.dev>
In-Reply-To: <242609@nixpkgs.nixlore.dev>
References: <242609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242609/commits/6fb7c460bab8d17009a5a50d6ca9e65d6245b677
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix    | 5 +++++
 .../haskell-modules/configuration-hackage2nix/broken.yaml    | 1 -
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 3 ++-
 pkgs/development/haskell-modules/hackage-packages.nix        | 3 +--
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2328d3214593..2c2f0a6d9264 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2080,6 +2080,11 @@ self: super: {
     Cabal-syntax = self.Cabal-syntax_3_10_1_0;
   });
 
+  # 2023-07-10: cabal-plan-bounds needs Cabal-syntax 3.10
+  cabal-plan-bounds = super.cabal-plan-bounds.overrideScope (self: super: {
+    Cabal-syntax = self.Cabal-syntax_3_10_1_0;
+  });
+
   large-hashable = lib.pipe (super.large-hashable.override {
     # https://github.com/factisresearch/large-hashable/commit/5ec9d2c7233fc4445303564047c992b693e1155c
     utf8-light = null;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 50e1ac50597a..ac9c1a12224c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -568,7 +568,6 @@ broken-packages:
   - cabal-meta
   - cabal-mon
   - cabal-nirvana
-  - cabal-plan-bounds
   - cabal-progdeps
   - cabalQuery
   - CabalSearch
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 32c72dba6cad..33bf18be6e45 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -322,11 +322,12 @@ package-maintainers:
   ncfavier:
     - lambdabot
   nomeata:
+    - cabal-plan-bounds
     - candid
     - leb128-cereal
-    - tasty-expected-failure
     - lhs2tex
     - rec-def
+    - tasty-expected-failure
   pacien:
     - ldgallery-compiler
   peti:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b2ca017da498..94af3f57efce 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -53704,9 +53704,8 @@ self: {
        ];
        description = "Derives cabal bounds from build plans";
        license = lib.licenses.bsd2;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "cabal-plan-bounds";
-       broken = true;
+       maintainers = [ lib.maintainers.nomeata ];
      }) {};
 
   "cabal-progdeps" = callPackage
