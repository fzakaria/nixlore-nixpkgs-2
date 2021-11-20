From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghcWithPackages: remove check for GHC >= 6.12
Date: Sat, 20 Nov 2021 16:50:05 +0000
Message-ID: <146770.patch.35e58858b8ed@nixpkgs.nixlore.dev>
In-Reply-To: <146770@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770/commits/35e58858b8ed932c66bc136b5270cad4ce2432f5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been quite a while since any version below that has been in use in
nixpkgs, so this check is almost certainly safe to remove.
---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index e5fe60a0ae5c..046f83e6db6c 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -9,9 +9,6 @@
 
 assert ghcLibdir != null -> (ghc.isGhcjs or false);
 
-# This wrapper works only with GHC 6.12 or later.
-assert lib.versionOlder "6.12" ghc.version || ghc.isGhcjs || ghc.isHaLVM;
-
 # It's probably a good idea to include the library "ghc-paths" in the
 # compiler environment, because we have a specially patched version of
 # that package in Nix that honors these environment variables
