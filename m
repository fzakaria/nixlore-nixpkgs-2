From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_26/31]_haskell.compiler:_Don=E2=80=98t_filter_redundant_?= =?utf-8?q?major_version_jobs?=
Date: Sun, 18 Sep 2022 11:54:49 +0000
Message-ID: <191788.patch.39a02ce04175@nixpkgs.nixlore.dev>
In-Reply-To: <191788@nixpkgs.nixlore.dev>
References: <191788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191788/commits/39a02ce041750f27bc55ad4d38125f40fc7793eb
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 529194b1d135..167896af4d2b 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -140,13 +140,7 @@ let
         # ghcjs attribute in their bootstrap package set (exposed via passthru) which
         # would otherwise be ignored by Hydra.
         bootGhcjs = (packagePlatforms pkgs.haskell.compiler.${ghcjsName}.passthru).bootGhcjs;
-      })) // {
-        ghc88 = {};
-        ghc810 = {};
-        ghc90 = {};
-        ghc92 = {};
-        ghc94 = {};
-      };
+      }));
 
       tests.haskell = packagePlatforms pkgs.tests.haskell;
 
