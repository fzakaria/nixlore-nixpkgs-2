From: "Daniel Rafaj" <daniel.rafaj@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump version of postgrest to 7.0.1 - change dependency protolude to depend on 0.3.0 - change configurator-pg dependency for protolude to depend on 0.3.0 as well
Date: Wed, 22 Jul 2020 09:13:43 +0000
Message-ID: <93632.patch.81492566ee6f@nixpkgs.nixlore.dev>
In-Reply-To: <93632@nixpkgs.nixlore.dev>
References: <93632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93632/commits/81492566ee6ffcf6d0523ae1a45eb56a10bc9e29
X-GitHub-Login: danielstaleiny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix       | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 9c0b506945c8..eb6219375d6b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -60261,7 +60261,7 @@ self: {
 
   "configurator-pg" = callPackage
     ({ mkDerivation, base, bytestring, containers, filepath, HUnit
-     , megaparsec, protolude, scientific, test-framework
+     , megaparsec, protolude_0_3_0, scientific, test-framework
      , test-framework-hunit, text
      }:
      mkDerivation {
@@ -60269,10 +60269,10 @@ self: {
        version = "0.2.3";
        sha256 = "0vbs52za4smxy8nag08ag2c9mjbpiw1a7ai5vd8is7db9732skfa";
        libraryHaskellDepends = [
-         base containers megaparsec protolude scientific text
+         base containers megaparsec protolude_0_3_0 scientific text
        ];
        testHaskellDepends = [
-         base bytestring filepath HUnit protolude test-framework
+         base bytestring filepath HUnit protolude_0_3_0 test-framework
          test-framework-hunit text
        ];
        description = "Reduced parser for configurator-ng config files";
@@ -198366,7 +198366,7 @@ self: {
        broken = true;
      }) {};
 
-  "postgrest" = callPackage
+  "postgrest_7_0_0" = callPackage
     ({ mkDerivation, aeson, aeson-qq, ansi-wl-pprint, async
      , auto-update, base, base64-bytestring, bytestring
      , case-insensitive, cassava, configurator-pg, containers
@@ -198412,7 +198412,7 @@ self: {
        license = stdenv.lib.licenses.mit;
      }) {};
 
-  "postgrest_7_0_1" = callPackage
+  "postgrest" = callPackage
     ({ mkDerivation, aeson, aeson-qq, ansi-wl-pprint, async
      , auto-update, base, base64-bytestring, bytestring
      , case-insensitive, cassava, configurator-pg, containers
@@ -198421,7 +198421,7 @@ self: {
      , hspec-wai, hspec-wai-json, HTTP, http-types
      , insert-ordered-containers, interpolatedstring-perl6, jose, lens
      , lens-aeson, monad-control, network, network-uri
-     , optparse-applicative, parsec, process, protolude, Ranged-sets
+     , optparse-applicative, parsec, process, protolude_0_3_0, Ranged-sets
      , regex-tdfa, retry, scientific, swagger2, text, time
      , transformers-base, unix, unordered-containers, vector, wai
      , wai-cors, wai-extra, wai-middleware-static, warp
@@ -198440,20 +198440,20 @@ self: {
          contravariant-extras cookie either gitrev hasql hasql-pool
          hasql-transaction heredoc HTTP http-types insert-ordered-containers
          interpolatedstring-perl6 jose lens lens-aeson network-uri
-         optparse-applicative parsec protolude Ranged-sets regex-tdfa
+         optparse-applicative parsec protolude_0_3_0 Ranged-sets regex-tdfa
          scientific swagger2 text time unordered-containers vector wai
          wai-cors wai-extra wai-middleware-static
        ];
        executableHaskellDepends = [
          auto-update base base64-bytestring bytestring directory either
-         hasql hasql-pool hasql-transaction network protolude retry text
+         hasql hasql-pool hasql-transaction network protolude_0_3_0 retry text
          time unix wai warp
        ];
        testHaskellDepends = [
          aeson aeson-qq async auto-update base base64-bytestring bytestring
          case-insensitive cassava containers contravariant hasql hasql-pool
          hasql-transaction heredoc hspec hspec-wai hspec-wai-json http-types
-         lens lens-aeson monad-control process protolude regex-tdfa text
+         lens lens-aeson monad-control process protolude_0_3_0 regex-tdfa text
          time transformers-base wai wai-extra
        ];
        description = "REST API for any Postgres database";
