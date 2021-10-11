From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] release-haskell.nix: test working packages with ghc921 as well
Date: Mon, 11 Oct 2021 11:09:22 +0000
Message-ID: <141247.patch.f3fcb440a2b0@nixpkgs.nixlore.dev>
In-Reply-To: <141247@nixpkgs.nixlore.dev>
References: <141247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141247/commits/f3fcb440a2b0b37c2e2a4acf513c18e1cc7aea44
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will produce some binary cache and CI for GHC 9.2.1. Specifically
we will notice when we can drop the head.hackage packages again.
---
 pkgs/top-level/release-haskell.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 545d4e8e7736..0cd73d68518a 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -304,17 +304,18 @@ let
       # and to confirm that critical packages for the
       # package sets (like Cabal, jailbreak-cabal) are
       # working as expected.
-      cabal-install = released;
+      cabal-install = released ++ [ compilerNames.ghc921 ];
       Cabal_3_6_2_0 = released ++ [ compilerNames.ghc921 ];
-      cabal2nix-unstable = released;
-      funcmp = released;
+      cabal2nix = released ++ [ compilerNames.ghc921 ];
+      cabal2nix-unstable = released ++ [ compilerNames.ghc921 ];
+      funcmp = released ++ [ compilerNames.ghc921 ];
       haskell-language-server = released;
       hoogle = released;
-      hsdns = released;
-      jailbreak-cabal = released;
-      language-nix = released;
-      nix-paths = released;
-      titlecase = released;
+      hsdns = released ++ [ compilerNames.ghc921 ];
+      jailbreak-cabal = released ++ [ compilerNames.ghc921 ];
+      language-nix = released ++ [ compilerNames.ghc921 ];
+      nix-paths = released ++ [ compilerNames.ghc921 ];
+      titlecase = released ++ [ compilerNames.ghc921 ];
       ghc-api-compat = released;
     })
     {
