From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/58] haskellPackages.inline-asm: restrict to x86
Date: Wed, 12 May 2021 13:06:28 +0000
Message-ID: <122719.patch.a9a5465f849b@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719/commits/a9a5465f849b76d625b39911402b2383a0d21399
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main executable uses x86 assembler, so we can't build it anywhere at
all.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 84c8a8e8c997..978dd86a9458 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -794,8 +794,8 @@ self: super: builtins.intersectAttrs super {
     ] ++ (drv.librarySystemDepends or []);
   });
 
-  # test suite uses x86 assembler
+  # uses x86 assembler
   inline-asm = overrideCabal super.inline-asm {
-    doCheck = pkgs.stdenv.hostPlatform.isx86;
+    platforms = pkgs.lib.platforms.isx86;
   };
 }
