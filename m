From: "Tommy Bidne" <tbidne@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.rest-rewrite: fix tests
Date: Wed, 28 Jun 2023 01:08:39 +0000
Message-ID: <240235.patch.8e83e7f62e2a@nixpkgs.nixlore.dev>
In-Reply-To: <240235@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235/commits/8e83e7f62e2a403a4636d38d889bb3735866267b
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml             |  2 +-
 .../configuration-hackage2nix/transitive-broken.yaml  |  2 --
 .../development/haskell-modules/configuration-nix.nix | 11 +++++++++++
 pkgs/development/haskell-modules/hackage-packages.nix |  4 +---
 4 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index f27ea26b095c..7b24a86ec414 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3137,6 +3137,7 @@ broken-packages:
   - linx-gateway
   - lipsum-gen
   - liquid
+  - liquidhaskell
   - liquidhaskell-cabal
   - Liquorice
   - list-fusion-probe
@@ -4518,7 +4519,6 @@ broken-packages:
   - resource-embed
   - respond
   - restartable
-  - rest-rewrite
   - restyle
   - resumable-exceptions
   - rethinkdb
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index de544296974c..eaed0117e92d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -2601,13 +2601,11 @@ dont-distribute-packages:
  - liquid-base
  - liquid-bytestring
  - liquid-containers
- - liquid-fixpoint
  - liquid-ghc-prim
  - liquid-parallel
  - liquid-platform
  - liquid-prelude
  - liquid-vector
- - liquidhaskell
  - liquidhaskell-cabal-demo
  - list-t-attoparsec
  - list-t-html-parser
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 24c6b766dc50..5151e97e2581 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -720,6 +720,17 @@ self: super: builtins.intersectAttrs super {
     '';
   }) super.sbv;
 
+  rest-rewrite = overrideCabal (drv: {
+    testToolDepends = (drv.testToolDepends or [ ]) ++ [ pkgs.graphviz pkgs.z3 ];
+
+    # Test suite 'rest' relies on the relative dir graphs/ existing. This
+    # is a problem for "out of tree" builds, as the directory is not copied
+    # over.
+    postPatch = ''
+      mkdir graphs
+    '';
+  }) super.rest-rewrite;
+
   # The test-suite requires a running PostgreSQL server.
   Frames-beam = dontCheck super.Frames-beam;
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index dbd82826804e..e5b3ee114959 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -184172,7 +184172,6 @@ self: {
        doCheck = false;
        description = "Predicate Abstraction-based Horn-Clause/Implication Constraint Solver";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "fixpoint";
      }) {inherit (pkgs) git; inherit (pkgs) nettools; 
          inherit (pkgs) z3;};
@@ -184297,6 +184296,7 @@ self: {
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "liquid";
+       broken = true;
      }) {inherit (pkgs) z3;};
 
   "liquidhaskell-cabal" = callPackage
@@ -250262,8 +250262,6 @@ self: {
        doHaddock = false;
        description = "Rewriting library with online termination checking";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "rest-snap" = callPackage
