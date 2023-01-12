From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/43] haskell.packages.ghcHEAD.xhtml: now available for cross compilers
Date: Thu, 12 Jan 2023 13:45:14 +0000
Message-ID: <210353.patch.358bae310f01@nixpkgs.nixlore.dev>
In-Reply-To: <210353@nixpkgs.nixlore.dev>
References: <210353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210353/commits/358bae310f019e8ad2c7d49a63445e2e6d642d9f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stage1 and Stage2 will unconditionally build xhtml with hadrian:
https://gitlab.haskell.org/ghc/ghc/-/blob/496607fdb77baf12e2fe263104ba5d0d700eee3b/hadrian/src/Settings/Default.hs#L140

terminfo is still conditional on non-cross (and not windows host which
doesn't matter that much, as we don't have native windows support atm).
---
 pkgs/development/haskell-modules/configuration-ghc-head.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-head.nix b/pkgs/development/haskell-modules/configuration-ghc-head.nix
index a2546c3dc5f4..b96526640bb0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-head.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-head.nix
@@ -53,9 +53,7 @@ self: super: {
   time = null;
   transformers = null;
   unix = null;
-  # GHC only bundles the xhtml library if haddock is enabled, check if this is
-  # still the case when updating: https://gitlab.haskell.org/ghc/ghc/-/blob/0198841877f6f04269d6050892b98b5c3807ce4c/ghc.mk#L463
-  xhtml = if self.ghc.hasHaddock or true then null else self.xhtml_3000_2_2_1;
+  xhtml = null;
 
   # https://github.com/tibbe/unordered-containers/issues/214
   unordered-containers = dontCheck super.unordered-containers;
