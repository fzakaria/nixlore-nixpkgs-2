From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] minetestWithMods: use --prefix instead of --set with wrapProgram for variable MINETEST_MOD_PATH.
Date: Sun, 04 Sep 2022 12:51:19 +0000
Message-ID: <189724.patch.f7e0090a77d2@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/f7e0090a77d2e63aec23d678f98171469844283b
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/minetest-with-mods.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
index c72ad11dd6ee..321ce9a41342 100644
--- a/pkgs/games/minetest/minetest-with-mods.nix
+++ b/pkgs/games/minetest/minetest-with-mods.nix
@@ -24,7 +24,7 @@ flip (
         ] ++ mods;
         postBuild = ''
           wrapProgram $out/bin/minetest \
-            --set MINETEST_MOD_PATH ${modPaths}
+            --prefix MINETEST_MOD_PATH : ${modPaths}
         '';
       }
     )
