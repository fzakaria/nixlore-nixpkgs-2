From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell.packages.ghcHEAD: Base overrides on 9.2 overrides
Date: Wed, 17 Nov 2021 12:11:15 +0000
Message-ID: <146381.patch.c3d33cf193b1@nixpkgs.nixlore.dev>
In-Reply-To: <146381@nixpkgs.nixlore.dev>
References: <146381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146381/commits/c3d33cf193b1b28ef107eda8efa895c541176fb7
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty much everything in 9.2 is an improvement for ghcHEAD today.
---
 pkgs/development/haskell-modules/configuration-ghc-head.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-head.nix b/pkgs/development/haskell-modules/configuration-ghc-head.nix
index 562a8fb44ba6..c3c1a9f05bf2 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-head.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-head.nix
@@ -9,7 +9,11 @@
 
 with haskellLib;
 
-self: super: {
+let
+  configuration-9_2 = import ./configuration-ghc-9.2.x.nix { inherit pkgs haskellLib; };
+in
+
+self: super: configuration-9_2 self super // {
 
   llvmPackages = pkgs.lib.dontRecurseIntoAttrs pkgs.llvmPackages_10;
 
