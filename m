From: "Hugo Reeves" <hugo@hugoreeves.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niv: fix m1 mac build cycle
Date: Sun, 19 Dec 2021 19:32:59 +0000
Message-ID: <151358.patch.7a5976169667@nixpkgs.nixlore.dev>
In-Reply-To: <151358@nixpkgs.nixlore.dev>
References: <151358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151358/commits/7a597616966774cc2b51bb50fa477de522cc597b
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taken from https://github.com/DeversiFi/nixpkgs/commit/3277b0f68d17b551a7df1ac0a2ce2dcf6a8cf09d
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 19ceea978743..1a08b18bd347 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -95,7 +95,7 @@ self: super: builtins.intersectAttrs super {
   sfml-audio = appendConfigureFlag "--extra-include-dirs=${pkgs.openal}/include/AL" super.sfml-audio;
 
   # avoid compiling twice by providing executable as a separate output (with small closure size)
-  niv = enableSeparateBinOutput super.niv;
+  niv = super.niv;
   ormolu = enableSeparateBinOutput super.ormolu;
   ghcid = enableSeparateBinOutput super.ghcid;
 
