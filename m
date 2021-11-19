From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] haskellPackages.hls-haddock-comment-plugin: no aarch64-linux tests
Date: Fri, 19 Nov 2021 12:22:03 +0000
Message-ID: <146621.patch.86c50292b054@nixpkgs.nixlore.dev>
In-Reply-To: <146621@nixpkgs.nixlore.dev>
References: <146621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146621/commits/86c50292b0540dd1cb16636342c938dd9ee5db42
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test suite triggers same RTS bug (?) as hls-hlint-plugin.
---
 pkgs/development/haskell-modules/configuration-arm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 95e2c737b347..29a962270559 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -100,6 +100,7 @@ self: super: {
   # rts/linker/elf_reloc_aarch64.c:98: encodeAddendAarch64: Assertion `isInt64(21+12, addend)' failed.
   hls-hlint-plugin = dontCheck super.hls-hlint-plugin;
   hls-ormolu-plugin = dontCheck super.hls-ormolu-plugin;
+  hls-haddock-comments-plugin = dontCheck super.hls-haddock-comments-plugin;
 
 
   # https://github.com/ekmett/half/issues/35
