From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] haskellPackages.hls-ormolu-plugin: Disable flaky test
Date: Thu, 21 Jul 2022 23:01:52 +0000
Message-ID: <182400.patch.759fed34c0ed@nixpkgs.nixlore.dev>
In-Reply-To: <182400@nixpkgs.nixlore.dev>
References: <182400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182400/commits/759fed34c0edd7749d394534a5bd1a7f5f8ff9f7
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 09336b009cf0..c39a4d59d1a0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -988,7 +988,6 @@ self: super: builtins.intersectAttrs super {
     hls-floskell-plugin
     hls-fourmolu-plugin
     hls-module-name-plugin
-    hls-ormolu-plugin
     hls-pragmas-plugin
     hls-splice-plugin;
   # Tests have file permissions expections that don‘t work with the nix store.
@@ -1004,6 +1003,7 @@ self: super: builtins.intersectAttrs super {
   hls-tactics-plugin = dontCheck super.hls-tactics-plugin;
   hls-call-hierarchy-plugin = dontCheck super.hls-call-hierarchy-plugin;
   hls-selection-range-plugin = dontCheck super.hls-selection-range-plugin;
+  hls-ormolu-plugin = dontCheck super.hls-ormolu-plugin;
 
   # Wants to execute cabal-install to (re-)build itself
   hint = dontCheck super.hint;
