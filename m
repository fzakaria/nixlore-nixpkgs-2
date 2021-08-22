From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.hasura-ekg-core: unbreak by adding overrides
Date: Sun, 22 Aug 2021 02:48:25 +0000
Message-ID: <135164.patch.c091b809cac3@nixpkgs.nixlore.dev>
In-Reply-To: <135164@nixpkgs.nixlore.dev>
References: <135164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135164/commits/c091b809cac3f099d01c9d01d6031c8b180d4d9d
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also similarly fixes haskellPackages.hasura-ekg-core.
---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e39efa48b307..8f45269c3008 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1302,6 +1302,17 @@ self: super: {
     doHaddock = false;
     version = "2.0.7";
   });
+  hasura-ekg-core = super.hasura-ekg-core.overrideScope (self: super: {
+    hspec = dontCheck self.hspec_2_8_3;
+    hspec-core = dontCheck self.hspec-core_2_8_3;
+    hspec-discover = dontCheck super.hspec-discover_2_8_3;
+  });
+  hasura-ekg-json = super.hasura-ekg-json.overrideScope (self: super: {
+    ekg-core = self.hasura-ekg-core;
+    hspec = dontCheck self.hspec_2_8_3;
+    hspec-core = dontCheck self.hspec-core_2_8_3;
+    hspec-discover = dontCheck super.hspec-discover_2_8_3;
+  });
   pg-client = overrideCabal (super.pg-client.override {
     resource-pool = self.hasura-resource-pool;
   }) (drv: {
