From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/87] haskellPackages.FractalArt: add AppKit framework to dependencies
Date: Mon, 03 May 2021 21:39:57 +0000
Message-ID: <121627.patch.d1d0c73dfb4e@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/d1d0c73dfb4eeabbca80d9258b57a40bf59577b4
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 74e4f9857d52..501d1572737b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -861,6 +861,7 @@ self: super: builtins.intersectAttrs super {
   FractalArt = overrideCabal super.FractalArt (drv: {
     librarySystemDepends = pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
       pkgs.darwin.libobjc
+      pkgs.darwin.apple_sdk.frameworks.AppKit
     ] ++ (drv.librarySystemDepends or []);
   });
 
