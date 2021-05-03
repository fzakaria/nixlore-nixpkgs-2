From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/87] top-level/release-haskell.nix: add more top-level haskell packages
Date: Mon, 03 May 2021 21:39:15 +0000
Message-ID: <121627.patch.6e98fdd7c323@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/6e98fdd7c323c1b78a0a13a867d9ac316cca29ad
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should now also include all packages that use haskellPackages in
some form where it is apparent from all-packages.nix.

Some of those probably could do with a cleanup (maybe fetchable from
hackage, many are missing justStaticExecutables).
---
 pkgs/top-level/release-haskell.nix | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index bf09485fa0db..d08580dd9418 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -83,12 +83,16 @@ let
 
     tests.haskell = packagePlatforms pkgs.tests.haskell;
 
-    # top-level haskell packages
+    # top-level packages that depend on haskellPackages
     inherit (pkgsPlatforms)
+      agda
       bench
+      bustle
+      blucontrol
       cabal-install
       cabal2nix
       cachix
+      cedille
       darcs
       dhall
       dhall-bash
@@ -97,15 +101,20 @@ let
       dhall-json
       dhall-nix
       dhall-text
+      diagrams-builder
       elm2nix
       fffuu
       futhark
+      ghcid
+      git-brunch
+      gitit
       glirc
       hadolint
       haskell-ci
       haskell-language-server
       hasura-graphql-engine
       hinit
+      hedgewars
       hledger
       hledger-iadd
       hledger-interest
@@ -113,7 +122,12 @@ let
       hledger-web
       hlint
       hpack
+      hyper-haskell
+      hyper-haskell-server-with-packages
       icepeak
+      idris
+      ihaskell
+      jl
       koka
       krank
       madlang
@@ -127,21 +141,33 @@ let
       nix-output-monitor
       nix-tree
       nixfmt
+      nota
+      ormolu
       pandoc
+      petrinizer
       place-cursor-at
+      pinboard-notes-backup
       shake
       shellcheck
+      sourceAndTags
       spacecookie
       splot
       stack
       stack2nix
       stutter
       stylish-haskell
+      taffybar
+      tamarin-prover
       taskell
+      termonad-with-packages
+      tldr-hs
       tweet-hs
       update-nix-fetchgit
       uuagc
+      vaultenv
       wstunnel
+      xmobar
+      xmonad-with-packages
       ;
 
     gitAndTools.git-annex = pkgsPlatforms.gitAndTools.git-annex;
