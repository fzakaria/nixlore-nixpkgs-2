From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Cachix: 1.3.3 -> 1.4
Date: Mon, 27 Mar 2023 13:40:24 +0000
Message-ID: <223392.patch.c52628687ba2@nixpkgs.nixlore.dev>
In-Reply-To: <223392@nixpkgs.nixlore.dev>
References: <223392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223392/commits/c52628687ba2a295e1fdcca39878d263f8b67c64
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix       | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 988d9a9f0b4d..74038a4f518b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -879,30 +879,29 @@ self: super: builtins.intersectAttrs super {
   domaindriven-core = dontCheck super.domaindriven-core;
 
   cachix = overrideCabal (drv: {
-    version = "1.3.3";
+    version = "1.4";
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
-      rev = "v1.3.3";
-      sha256 = "sha256-xhLCsAkz5c+XIqQ4eGY9bSp3zBgCDCaHXZ2HLk8vqmE=";
+      rev = "v1.4";
+      sha256 = "sha256-oLGeqO8jtR1pGEaiwKR6SRP9gRXg6shMs8k0kIU7u5M=";
     };
-    buildDepends = [ self.conduit-concurrent-map ];
+    buildDepends = [ self.conduit-concurrent-map self.direct-sqlite ];
     postUnpack = "sourceRoot=$sourceRoot/cachix";
     postPatch = ''
-      sed -i 's/1.3.2/1.3.3/' cachix.cabal
+      sed -i 's/1.3.3/1.4/' cachix.cabal
     '';
   }) (super.cachix.override {
-    nix = self.hercules-ci-cnix-store.passthru.nixPackage;
     fsnotify = dontCheck super.fsnotify_0_4_1_0;
     hnix-store-core = super.hnix-store-core_0_6_1_0;
   });
   cachix-api = overrideCabal (drv: {
-    version = "1.3.3";
+    version = "1.4";
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
-      rev = "v1.3.3";
-      sha256 = "sha256-xhLCsAkz5c+XIqQ4eGY9bSp3zBgCDCaHXZ2HLk8vqmE=";
+      rev = "v1.4";
+      sha256 = "sha256-oLGeqO8jtR1pGEaiwKR6SRP9gRXg6shMs8k0kIU7u5M=";
     };
     postUnpack = "sourceRoot=$sourceRoot/cachix-api";
   }) super.cachix-api;
