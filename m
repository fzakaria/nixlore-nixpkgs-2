From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/87] top-level/release-haskell.nix: use top-level git-annex attribute
Date: Mon, 03 May 2021 21:39:30 +0000
Message-ID: <121627.patch.07dd4a91f572@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/07dd4a91f572762c99172903334b2e884c8f7a53
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves us from the annoyances of the gitAndTools attribute set which
doesn't have recurseForDerivations and is thus ignored by
packagePlatforms.
---
 pkgs/top-level/release-haskell.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 2d99c41ca6e6..cce010642d33 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -67,9 +67,7 @@ let
   };
 
   # hydra jobs for `pkgs` of which we import a subset of
-  pkgsPlatforms = packagePlatforms pkgs // {
-    gitAndTools = packagePlatforms pkgs.gitAndTools;
-  };
+  pkgsPlatforms = packagePlatforms pkgs;
 
   # names of packages in an attribute set that are maintained
   maintainedPkgNames = set: builtins.attrNames
@@ -110,6 +108,7 @@ let
       fffuu
       futhark
       ghcid
+      git-annex
       git-brunch
       gitit
       glirc
@@ -186,7 +185,6 @@ let
       zsh-git-prompt
       ;
 
-    gitAndTools.git-annex = pkgsPlatforms.gitAndTools.git-annex;
     elmPackages.elm = pkgsPlatforms.elmPackages.elm;
   } // versionedCompilerJobs {
     # Packages which should be checked on more than the
