From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] minetestWithMods: use --prefix instead of --set with wrapProgram for variable MINETEST_MOD_PATH.
Date: Thu, 06 Oct 2022 12:36:33 +0000
Message-ID: <194749.patch.b18e93aa88b4@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/b18e93aa88b4d5e96cdd0de73721e0f20bb03d88
X-GitHub-Login: fgaz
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
