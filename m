From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] haskellPackages.candid: 0.2 -> 0.3
Date: Wed, 29 Sep 2021 21:47:45 +0000
Message-ID: <139967.patch.35813c6f04d7@nixpkgs.nixlore.dev>
In-Reply-To: <139967@nixpkgs.nixlore.dev>
References: <139967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139967/commits/35813c6f04d74f6ad3f3cbe64976aa549ab17478
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the cabal configure flags don't affect the doctest suite
necessarily, so upgrading candid manually is much easier.
---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b2708b495c41..972337f86838 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1992,8 +1992,14 @@ EOT
   hw-xml = assert pkgs.lib.versionOlder self.generic-lens.version "2.2.0.0";
     doJailbreak super.hw-xml;
 
-  # doctests fail due to deprecation warnings
+  # doctests fail due to deprecation warnings in 0.2
   candid = assert pkgs.lib.versionOlder super.candid.version "0.3";
-    appendConfigureFlags super.candid [ "--ghc-option=-Wno-deprecations" ];
+    overrideCabal super.candid (drv: {
+      version = "0.3";
+      sha256 = "0zq29zddkkwvlyz9qmxl942ml53m6jawl4m5rkb2510glbkcvr5x";
+      libraryHaskellDepends = drv.libraryHaskellDepends ++ [
+        self.file-embed
+      ];
+    });
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
