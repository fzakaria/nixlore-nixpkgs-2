From: "Nicolas Mattia" <nicolas@nmattia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "niv: only build the executable (#106906)"
Date: Thu, 17 Dec 2020 10:25:46 +0000
Message-ID: <107091.patch.82ecb30c6935@nixpkgs.nixlore.dev>
In-Reply-To: <107091@nixpkgs.nixlore.dev>
References: <107091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107091/commits/82ecb30c69352cb71eed42093465edafc43d6c5b
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 545c48e8448b10b22a8e4ceb5eb2f688d08a2f10.

The niv executable is not present in `nix-build -A niv` otherwise, see
the comments in https://github.com/NixOS/nixpkgs/pull/106906.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44072b23fb4d..3b0f52f85feb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12515,7 +12515,7 @@ in
 
   hercules-ci-agent = callPackage ../development/tools/continuous-integration/hercules-ci-agent { };
 
-  niv = haskell.lib.justStaticExecutables haskellPackages.niv;
+  niv = haskellPackages.niv.bin;
 
   ormolu = haskellPackages.ormolu.bin;
 
