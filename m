From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cardano-wallet: Add maintainer info
Date: Thu, 24 Feb 2022 21:28:52 +0000
Message-ID: <161723.patch.e1eafe45b372@nixpkgs.nixlore.dev>
In-Reply-To: <161723@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723/commits/e1eafe45b37215e425e5261e61f52fc029c88164
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  10 +
 .../blockchains/cardano/default.nix           | 394 ++++++++++++++----
 2 files changed, 324 insertions(+), 80 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 965b7624c959..0377adf28ce7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6942,6 +6942,16 @@
       fingerprint = "CC50 F82C 985D 2679 0703  AF15 19B0 82B3 DEFE 5451";
     }];
   };
+  leifhelm = {
+    name = "Jakob Leifhelm";
+    email = "jakob.leifhelm@gmail.com";
+    github = "leifhelm";
+    githubId = 31693262;
+    keys = [{
+      longkeyid = "rsa4096/0x6817AA0238100822";
+      fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822";
+    }];
+  };
   leixb = {
     email = "abone9999+nixpkgs@gmail.com";
     matrix = "@leix_b:matrix.org";
diff --git a/pkgs/applications/blockchains/cardano/default.nix b/pkgs/applications/blockchains/cardano/default.nix
index 519a8daa6404..45bbcc110417 100644
--- a/pkgs/applications/blockchains/cardano/default.nix
+++ b/pkgs/applications/blockchains/cardano/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, callPackage, haskell, libsodium, cddl, cbor-diag }:
+{ lib, stdenv, fetchFromGitHub, callPackage, haskell, libsodium, cddl, cbor-diag }:
 
 let
   pname = "cardano-wallet";
@@ -16,145 +16,379 @@ let
   hsPkgs = haskell.packages.ghc8107.override {
     overrides = self: super: with haskell.lib.compose; {
       # cardano-addresses
-      cardano-addresses = self.callPackage ./packages/cardano-addresses.nix { hspec-golden = super.hspec-golden_0_1_0_3; };
+      cardano-addresses = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-addresses.nix { hspec-golden = super.hspec-golden_0_1_0_3; });
+
       cardano-addresses-cli = overrideCabal (drv: {
         preCheck = ''export PATH="$PWD/dist/build/cardano-address:$PATH"'';
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/cardano-addresses-cli.nix { cardano-address = null; });
 
       # cardano-base
-      base-deriving-via = self.callPackage ./packages/base-deriving-via.nix { };
-      cardano-binary = self.callPackage ./packages/cardano-binary.nix { };
-      cardano-binary-test = self.callPackage ./packages/cardano-binary-test.nix { };
-      cardano-crypto-class = addBuildDepend libsodium (self.callPackage ./packages/cardano-crypto-class.nix { });
-      cardano-crypto-praos = appendConfigureFlags [ "-f" "-external-libsodium-vrf" ] (self.callPackage ./packages/cardano-crypto-praos.nix { });
-      cardano-crypto-tests = self.callPackage ./packages/cardano-crypto-tests.nix { };
-      cardano-slotting = self.callPackage ./packages/cardano-slotting.nix { };
-      measures = self.callPackage ./packages/measures.nix { };
-      orphans-deriving-via = self.callPackage ./packages/orphans-deriving-via.nix { };
-      strict-containers = self.callPackage ./packages/strict-containers.nix { };
+      base-deriving-via = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/base-deriving-via.nix { });
+
+      cardano-binary = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-binary.nix { });
+
+      cardano-binary-test = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-binary-test.nix { });
+
+      cardano-crypto-class = overrideCabal (drv: {
+        buildDepends = (drv.buildDepends or []) ++ [ libsodium ];
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-crypto-class.nix { });
+
+      cardano-crypto-praos = overrideCabal (drv: {
+        configureFlags = (drv.configureFlags or []) ++ [ "-f" "-external-libsodium-vrf" ];
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-crypto-praos.nix { });
+
+      cardano-crypto-tests = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-crypto-tests.nix { });
+
+      cardano-slotting = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-slotting.nix { });
+
+      measures = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/measures.nix { });
+
+      orphans-deriving-via = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/orphans-deriving-via.nix { });
+
+      strict-containers = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/strict-containers.nix { });
 
       # cardano-config
-      cardano-config = self.callPackage ./packages/cardano-config.nix { };
+      cardano-config = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-config.nix { });
 
       # cardano-crypto
-      cardano-crypto = self.callPackage ./packages/cardano-crypto.nix { };
+      cardano-crypto = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-crypto.nix { });
 
       # cardano-ledger
-      byron-spec-chain = self.callPackage ./packages/byron-spec-chain.nix { };
-      byron-spec-ledger = self.callPackage ./packages/byron-spec-ledger.nix { };
-      cardano-crypto-test = self.callPackage ./packages/cardano-crypto-test.nix { };
-      cardano-crypto-wrapper = self.callPackage ./packages/cardano-crypto-wrapper.nix { };
-      cardano-data = self.callPackage ./packages/cardano-data.nix { };
-      cardano-ledger-alonzo = self.callPackage ./packages/cardano-ledger-alonzo.nix { };
+      byron-spec-chain = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/byron-spec-chain.nix { });
+
+      byron-spec-ledger = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/byron-spec-ledger.nix { });
+
+      cardano-crypto-test = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-crypto-test.nix { });
+
+      cardano-crypto-wrapper = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-crypto-wrapper.nix { });
+
+      cardano-data = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-data.nix { });
+
+      cardano-ledger-alonzo = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-ledger-alonzo.nix { });
+
       cardano-ledger-byron = overrideCabal (drv: {
         jailbreak = true;
         preCheck = ''
           export CARDANO_MAINNET_MIRROR="${cardano-mainnet-mirror}/epochs"
         '';
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/cardano-ledger-byron.nix { });
-      cardano-ledger-byron-test = self.callPackage ./packages/cardano-ledger-byron-test.nix { };
-      cardano-ledger-core = self.callPackage ./packages/cardano-ledger-core.nix { };
-      cardano-ledger-pretty = self.callPackage ./packages/cardano-ledger-pretty.nix { };
-      cardano-ledger-shelley = self.callPackage ./packages/cardano-ledger-shelley.nix { };
+
+      cardano-ledger-byron-test = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-ledger-byron-test.nix { });
+
+      cardano-ledger-core = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-ledger-core.nix { });
+
+      cardano-ledger-pretty = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-ledger-pretty.nix { });
+
+      cardano-ledger-shelley = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-ledger-shelley.nix { });
+
       cardano-ledger-shelley-test = overrideCabal (drv: {
         testToolDepends = (drv.testToolDepends or []) ++ [ cddl cbor-diag ];
         testFlags = [
           "-p" "!/ShelleyGenesis JSON golden test/"
         ];
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/cardano-ledger-shelley-test.nix { });
-      cardano-ledger-shelley-ma = self.callPackage ./packages/cardano-ledger-shelley-ma.nix { };
-      cardano-protocol-tpraos = self.callPackage ./packages/cardano-protocol-tpraos.nix { };
-      compact-map = self.callPackage ./packages/compact-map.nix { };
-      non-integral = self.callPackage ./packages/non-integral.nix { };
-      set-algebra = self.callPackage ./packages/set-algebra.nix { };
-      small-steps = self.callPackage ./packages/small-steps.nix { };
-      small-steps-test = self.callPackage ./packages/small-steps-test.nix { };
+
+      cardano-ledger-shelley-ma = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-ledger-shelley-ma.nix { });
+
+      cardano-protocol-tpraos = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-protocol-tpraos.nix { });
+
+      compact-map = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/compact-map.nix { });
+
+      non-integral = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/non-integral.nix { });
+
+      set-algebra = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/set-algebra.nix { });
+
+      small-steps = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/small-steps.nix { });
+
+      small-steps-test = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/small-steps-test.nix { });
 
       # cardano-node
       cardano-api = overrideCabal (drv: {
         jailbreak = true;
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/cardano-api.nix { });
-      cardano-cli = dontCheck (self.callPackage ./packages/cardano-cli.nix { }); # cabal cannot find library cardano-api:gen
+
+      cardano-cli = overrideCabal (drv: {
+        doCheck = false; # cabal cannot find library cardano-api:gen
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-cli.nix { });
+
       cardano-node = overrideCabal (drv: {
         jailbreak = true;
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/cardano-node.nix { });
 
       # cardano-prelude
-      cardano-prelude = self.callPackage ./packages/cardano-prelude.nix { };
-      cardano-prelude-test = self.callPackage ./packages/cardano-prelude-test.nix { };
+      cardano-prelude = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-prelude.nix { });
+
+      cardano-prelude-test = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-prelude-test.nix { });
 
       # cardano-sl-x509
-      cardano-sl-x509 = self.callPackage ./packages/cardano-sl-x509.nix { };
+      cardano-sl-x509 = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-sl-x509.nix { });
 
       # cardano-wallet
-      cardano-numeric = self.callPackage ./packages/cardano-numeric.nix { };
+      cardano-numeric = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-numeric.nix { });
+
       cardano-wallet = overrideCabal (drv: {
         testToolDepends = (drv.testToolDepends or []) ++ [ self.cardano-cli self.cardano-node ];
         preCheck = ''export PATH="$PWD/dist/build/cardano-wallet:$PATH"'';
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/cardano-wallet.nix { });
-      cardano-wallet-cli = self.callPackage ./packages/cardano-wallet-cli.nix { };
-      cardano-wallet-core = doJailbreak (dontCheck (self.callPackage ./packages/cardano-wallet-core.nix { }));
-      cardano-wallet-core-integration = self.callPackage ./packages/cardano-wallet-core-integration.nix { };
-      cardano-wallet-launcher = self.callPackage ./packages/cardano-wallet-launcher.nix { };
-      cardano-wallet-test-utils = self.callPackage ./packages/cardano-wallet-test-utils.nix { };
-      dbvar = self.callPackage ./packages/dbvar.nix { };
-      strict-non-empty-containers = self.callPackage ./packages/strict-non-empty-containers.nix { };
-      text-class = self.callPackage ./packages/text-class.nix { };
+
+      cardano-wallet-cli = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-wallet-cli.nix { });
+
+      cardano-wallet-core = overrideCabal (drv: {
+        jailbreak = true;
+        doCheck = false;
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-wallet-core.nix { });
+
+      cardano-wallet-core-integration = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-wallet-core-integration.nix { });
+
+      cardano-wallet-launcher = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-wallet-launcher.nix { });
+
+      cardano-wallet-test-utils = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/cardano-wallet-test-utils.nix { });
+
+      dbvar = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/dbvar.nix { });
+
+      strict-non-empty-containers = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/strict-non-empty-containers.nix { });
+
+      text-class = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/text-class.nix { });
 
       # goblins
-      goblins = self.callPackage ./packages/goblins.nix { };
+      goblins = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/goblins.nix { });
 
       # hedgehog-extras
-      hedgehog-extras = doJailbreak (self.callPackage ./packages/hedgehog-extras.nix { }); # aeson 1.5.5.1
+      hedgehog-extras = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/hedgehog-extras.nix { });
 
       # iohk-monitoring-framework
-      contra-tracer = self.callPackage ./packages/contra-tracer.nix { };
+      contra-tracer = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/contra-tracer.nix { });
+
       iohk-monitoring = overrideCabal (drv: {
         testFlags = [
           "-p" "!(/parsed representation/||/static representation/)"
         ];
+        maintainers = with lib.maintainers; [ leifhelm ];
       }) (self.callPackage ./packages/iohk-monitoring.nix { });
-      lobemo-backend-aggregation = self.callPackage ./packages/lobemo-backend-aggregation.nix { };
-      lobemo-backend-ekg = self.callPackage ./packages/lobemo-backend-ekg.nix { };
-      lobemo-backend-monitoring = self.callPackage ./packages/lobemo-backend-monitoring.nix { };
-      lobemo-backend-trace-forwarder = self.callPackage ./packages/lobemo-backend-trace-forwarder.nix { };
-      lobemo-scribe-systemd = self.callPackage ./packages/lobemo-scribe-systemd.nix { };
-      tracer-transformers = self.callPackage ./packages/tracer-transformers.nix { };
+
+      lobemo-backend-aggregation = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/lobemo-backend-aggregation.nix { });
+
+      lobemo-backend-ekg = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/lobemo-backend-ekg.nix { });
+
+      lobemo-backend-monitoring = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/lobemo-backend-monitoring.nix { });
+
+      lobemo-backend-trace-forwarder = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/lobemo-backend-trace-forwarder.nix { });
+
+      lobemo-scribe-systemd = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/lobemo-scribe-systemd.nix { });
+
+      tracer-transformers = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/tracer-transformers.nix { });
 
       # optparse-applicative
-      optparse-applicative-fork = dontCheck (self.callPackage ./packages/optparse-applicative-fork.nix { });
+      optparse-applicative-fork = overrideCabal (drv: {
+        doCheck = false;
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/optparse-applicative-fork.nix { });
 
       # ouroboros-network
-      io-classes = self.callPackage ./packages/io-classes.nix { };
-      io-sim = self.callPackage ./packages/io-sim.nix { };
-      monoidal-synchronisation = self.callPackage ./packages/monoidal-synchronisation.nix { };
-      ntp-client = self.callPackage ./packages/ntp-client.nix { };
-      network-mux = self.callPackage ./packages/network-mux.nix { };
-      ouroboros-consensus = doJailbreak (self.callPackage ./packages/ouroboros-consensus.nix { });
-      ouroboros-consensus-byron = doJailbreak (self.callPackage ./packages/ouroboros-consensus-byron.nix { cryptonite = super.cryptonite_0_27; });
-      ouroboros-consensus-cardano = self.callPackage ./packages/ouroboros-consensus-cardano.nix { };
-      ouroboros-consensus-protocol = self.callPackage ./packages/ouroboros-consensus-protocol.nix { };
-      ouroboros-consensus-shelley = self.callPackage ./packages/ouroboros-consensus-shelley.nix { };
-      ouroboros-network = addTestToolDepends [
-        cddl
-        cbor-diag
-      ] (self.callPackage ./packages/ouroboros-network.nix { });
-      ouroboros-network-framework = doJailbreak (self.callPackage ./packages/ouroboros-network-framework.nix { });
-      ouroboros-network-testing = self.callPackage ./packages/ouroboros-network-testing.nix { };
-      strict-stm = self.callPackage ./packages/strict-stm.nix { };
-      typed-protocols = self.callPackage ./packages/typed-protocols.nix { };
-      typed-protocols-cborg = self.callPackage ./packages/typed-protocols-cborg.nix { };
-      typed-protocols-examples = self.callPackage ./packages/typed-protocols-examples.nix { };
+      io-classes = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/io-classes.nix { });
+
+      io-sim = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/io-sim.nix { });
+
+      monoidal-synchronisation = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/monoidal-synchronisation.nix { });
+
+      ntp-client = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ntp-client.nix { });
+
+      network-mux = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/network-mux.nix { });
+
+      ouroboros-consensus = overrideCabal (drv: {
+        jailbreak = true;
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-consensus.nix { });
+
+      ouroboros-consensus-byron = overrideCabal (drv: {
+        jailbreak = true;
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-consensus-byron.nix { cryptonite = super.cryptonite_0_27; });
+
+      ouroboros-consensus-cardano = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-consensus-cardano.nix { });
+
+      ouroboros-consensus-protocol = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-consensus-protocol.nix { });
+
+      ouroboros-consensus-shelley = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-consensus-shelley.nix { });
+
+      ouroboros-network = overrideCabal (drv: {
+        testToolDepends = (drv.testToolDepends or []) ++ [ cbor-diag cddl ];
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-network.nix { });
+
+      ouroboros-network-framework = overrideCabal (drv: {
+        jailbreak = true;
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-network-framework.nix { });
+
+      ouroboros-network-testing = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/ouroboros-network-testing.nix { });
+
+      strict-stm = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/strict-stm.nix { });
+
+      typed-protocols = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/typed-protocols.nix { });
+
+      typed-protocols-cborg = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/typed-protocols-cborg.nix { });
+
+      typed-protocols-examples = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/typed-protocols-examples.nix { });
 
       # plutus
-      plutus-core = doJailbreak (self.callPackage ./packages/plutus-core.nix { ral = super.ral_0_1; });
-      plutus-ledger-api = self.callPackage ./packages/plutus-ledger-api.nix { };
-      plutus-tx = self.callPackage ./packages/plutus-tx.nix { };
-      prettyprinter-configurable = self.callPackage ./packages/prettyprinter-configurable.nix { };
-      word-array = self.callPackage ./packages/word-array.nix { };
+      plutus-core = overrideCabal (drv: {
+        jailbreak = true;
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/plutus-core.nix { ral = super.ral_0_1; });
+
+      plutus-ledger-api = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/plutus-ledger-api.nix { });
+
+      plutus-tx = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/plutus-tx.nix { });
+
+      prettyprinter-configurable = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/prettyprinter-configurable.nix { });
+
+      word-array = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/word-array.nix { });
 
       # Win32-network
-      Win32-network = self.callPackage ./packages/Win32-network.nix { };
+      Win32-network = overrideCabal (drv: {
+        maintainers = with lib.maintainers; [ leifhelm ];
+      }) (self.callPackage ./packages/Win32-network.nix { });
 
       # other
       aeson = super.aeson_1_5_6_0;
