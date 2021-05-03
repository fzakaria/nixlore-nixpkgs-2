From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/87] top-level/release-haskell.nix: add less obvious top-level haskell pkgs
Date: Mon, 03 May 2021 21:39:29 +0000
Message-ID: <121627.patch.6784d2b87c27@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/6784d2b87c275b32f04e27e95ac9e73a9135b9e0
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were found by grepping for haskellPackages in the whole
repository.
---
 pkgs/top-level/release-haskell.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d08580dd9418..2d99c41ca6e6 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -86,14 +86,18 @@ let
     # top-level packages that depend on haskellPackages
     inherit (pkgsPlatforms)
       agda
+      arion
       bench
       bustle
       blucontrol
       cabal-install
       cabal2nix
       cachix
+      carp
       cedille
+      client-ip-echo
       darcs
+      dconf2nix
       dhall
       dhall-bash
       dhall-docs
@@ -113,6 +117,8 @@ let
       haskell-ci
       haskell-language-server
       hasura-graphql-engine
+      hci
+      hercules-ci-agent
       hinit
       hedgewars
       hledger
@@ -130,8 +136,11 @@ let
       jl
       koka
       krank
+      lambdabot
+      ldgallery
       madlang
       matterhorn
+      mueval
       neuron-notes
       niv
       nix-delegate
@@ -139,18 +148,22 @@ let
       nix-diff
       nix-linter
       nix-output-monitor
+      nix-script
       nix-tree
       nixfmt
       nota
       ormolu
       pandoc
+      pakcs
       petrinizer
       place-cursor-at
       pinboard-notes-backup
+      pretty-simple
       shake
       shellcheck
       sourceAndTags
       spacecookie
+      spago
       splot
       stack
       stack2nix
@@ -163,14 +176,18 @@ let
       tldr-hs
       tweet-hs
       update-nix-fetchgit
+      uqm
       uuagc
       vaultenv
       wstunnel
       xmobar
       xmonad-with-packages
+      yi
+      zsh-git-prompt
       ;
 
     gitAndTools.git-annex = pkgsPlatforms.gitAndTools.git-annex;
+    elmPackages.elm = pkgsPlatforms.elmPackages.elm;
   } // versionedCompilerJobs {
     # Packages which should be checked on more than the
     # default GHC version. This list can be used to test
