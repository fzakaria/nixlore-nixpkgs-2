From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/58] haskellPackages: fix eval of configuration-nix.nix
Date: Wed, 12 May 2021 13:06:31 +0000
Message-ID: <122719.patch.c7e74545ee37@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719/commits/c7e74545ee378bebf8f4c60dac8c01ce9a46017d
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5c9c74310221..afebab004525 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -796,7 +796,7 @@ self: super: builtins.intersectAttrs super {
 
   # uses x86 assembler
   inline-asm = overrideCabal super.inline-asm {
-    platforms = pkgs.lib.platforms.isx86;
+    platforms = pkgs.lib.platforms.x86;
   };
 
   # uses x86 assembler in C bits
