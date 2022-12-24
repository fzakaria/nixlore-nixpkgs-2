From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] haskell.packages.ghc810.haskell-language-server: fix eval
Date: Sat, 24 Dec 2022 10:20:12 +0000
Message-ID: <207542.patch.bb6e7f184d10@nixpkgs.nixlore.dev>
In-Reply-To: <207542@nixpkgs.nixlore.dev>
References: <207542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207542/commits/bb6e7f184d107ed840f3e2a1946bd571a24b37b8
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark some packages as not broken on this GHC version to fix eval errors.
---
 .../haskell-modules/configuration-ghc-8.10.x.nix         | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 518d1414750d..afa268a2cfd0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -118,15 +118,18 @@ self: super: {
     ]) (super.hls-brittany-plugin.overrideScope (lself: lsuper: {
     brittany = doJailbreak lself.brittany_0_13_1_2;
     aeson = lself.aeson_1_5_6_0;
-    multistate = dontCheck lsuper.multistate;
+    multistate = doDistribute (markUnbroken (dontCheck lsuper.multistate));
     lsp-types = doJailbreak lsuper.lsp-types; # Checks require aeson >= 2.0
   }))));
 
   # This package is marked as unbuildable on GHC 9.2, so hackage2nix doesn't include any dependencies.
   # See https://github.com/NixOS/nixpkgs/pull/205902 for why we use `self.<package>.scope`
-  hls-haddock-comments-plugin = addBuildDepends (with self.hls-haddock-comments-plugin.scope; [
+  hls-haddock-comments-plugin = doDistribute (markUnbroken (addBuildDepends (with self.hls-haddock-comments-plugin.scope; [
     ghc-exactprint ghcide hls-plugin-api hls-refactor-plugin lsp-types unordered-containers
-  ]) super.hls-haddock-comments-plugin;
+  ]) super.hls-haddock-comments-plugin));
+
+  hls-splice-plugin = doDistribute (markUnbroken super.hls-splice-plugin);
+  hls-tactics-plugin = doDistribute (markUnbroken super.hls-tactics-plugin);
 
   mime-string = disableOptimization super.mime-string;
 
