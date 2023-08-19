From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix Haskell packages `lsp_2_1_0_0` and `hls-plugin-api`
Date: Sat, 19 Aug 2023 04:01:00 +0000
Message-ID: <250095.patch.f2fbf1e56be2@nixpkgs.nixlore.dev>
In-Reply-To: <250095@nixpkgs.nixlore.dev>
References: <250095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250095/commits/f2fbf1e56be256ba5dc63597f8259e4107199203
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build .#haskellPackages.hls-plugin-api

nix build .#haskellPackages.lsp_2_1_0_0
```
both work now
---
 .../development/haskell-modules/hackage-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1e26097db52e..fc16b3cc87f7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -148464,7 +148464,7 @@ self: {
     ({ mkDerivation, aeson, base, co-log-core, containers, criterion
      , data-default, deepseq, dependent-map, dependent-sum, Diff, dlist
      , extra, filepath, ghc, hashable, hls-graph, hw-fingertree, lens
-     , lens-aeson, lsp, lsp-types, megaparsec, mtl, opentelemetry
+     , lens-aeson, lsp_2_1_0_0, lsp-types_2_0_1_1, megaparsec, mtl, opentelemetry
      , optparse-applicative, prettyprinter, random, random-fu
      , regex-tdfa, row-types, stm, tasty, tasty-hunit, tasty-quickcheck
      , tasty-rerun, text, time, transformers, unix, unliftio
@@ -148477,16 +148477,16 @@ self: {
        libraryHaskellDepends = [
          aeson base co-log-core containers data-default dependent-map
          dependent-sum Diff dlist extra filepath ghc hashable hls-graph
-         hw-fingertree lens lens-aeson lsp megaparsec mtl opentelemetry
+         hw-fingertree lens lens-aeson lsp_2_1_0_0 megaparsec mtl opentelemetry
          optparse-applicative prettyprinter regex-tdfa row-types stm text
          time transformers unix unliftio unordered-containers
        ];
        testHaskellDepends = [
-         base containers lsp-types tasty tasty-hunit tasty-quickcheck
+         base containers lsp-types_2_0_1_1 tasty tasty-hunit tasty-quickcheck
          tasty-rerun text
        ];
        benchmarkHaskellDepends = [
-         base criterion deepseq lsp-types random random-fu
+         base criterion deepseq lsp-types_2_0_1_1 random random-fu
        ];
        description = "Haskell Language Server API for plugin communication";
        license = lib.licenses.asl20;
@@ -190968,7 +190968,7 @@ self: {
   "lsp_2_1_0_0" = callPackage
     ({ mkDerivation, aeson, async, attoparsec, base, bytestring
      , co-log-core, containers, data-default, directory, exceptions
-     , filepath, hashable, hspec, hspec-discover, lens, lsp-types, mtl
+     , filepath, hashable, hspec, hspec-discover, lens, lsp-types_2_0_1_1, mtl
      , prettyprinter, random, row-types, sorted-list, stm, temporary
      , text, text-rope, transformers, unliftio-core
      , unordered-containers, uuid
@@ -190981,7 +190981,7 @@ self: {
        isExecutable = true;
        libraryHaskellDepends = [
          aeson async attoparsec base bytestring co-log-core containers
-         data-default directory exceptions filepath hashable lens lsp-types
+         data-default directory exceptions filepath hashable lens lsp-types_2_0_1_1
          mtl prettyprinter random row-types sorted-list stm temporary text
          text-rope transformers unliftio-core unordered-containers uuid
        ];
