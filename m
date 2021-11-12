From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] haskell.compiler.ghcjs: fix evaluation regression
Date: Fri, 12 Nov 2021 04:03:31 +0000
Message-ID: <145582.patch.e8f9f6efb6d0@nixpkgs.nixlore.dev>
In-Reply-To: <145582@nixpkgs.nixlore.dev>
References: <145582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145582/commits/e8f9f6efb6d0c1692918ff3e260744201d2c84ca
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The treewide change 8547db919a05c86fe724b972b3130f305d6f4267 was done
incorrectly for ghcjs. This hasn't been noticed so far due to a lack of
CI.
---
 pkgs/development/compilers/ghcjs/8.10/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs/8.10/default.nix b/pkgs/development/compilers/ghcjs/8.10/default.nix
index 6b8a251197d8..b6c2f7e72ee0 100644
--- a/pkgs/development/compilers/ghcjs/8.10/default.nix
+++ b/pkgs/development/compilers/ghcjs/8.10/default.nix
@@ -3,7 +3,7 @@
 , callPackage
 , fetchgit
 , ghcjsSrcJson ? null
-, ghcjsSrc ? fetchgit lib.importJSON ghcjsSrcJson
+, ghcjsSrc ? fetchgit (lib.importJSON ghcjsSrcJson)
 , bootPkgs
 , stage0
 , haskellLib
