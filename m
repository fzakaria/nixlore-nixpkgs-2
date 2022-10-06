From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] minetestWithMods: only leave as overridable arguments those for which override is plausible.
Date: Thu, 06 Oct 2022 12:36:28 +0000
Message-ID: <194749.patch.1148b3ca74ce@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/1148b3ca74ce3c799be370068b7339e50c7c7815
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/minetest-with-mods.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
index ef44be11a2c9..c72ad11dd6ee 100644
--- a/pkgs/games/minetest/minetest-with-mods.nix
+++ b/pkgs/games/minetest/minetest-with-mods.nix
@@ -6,9 +6,7 @@ flip (
 
   pkgs.makeOverridable
     (
-      { symlinkJoin
-      , makeWrapper
-      , minetest-mods
+      { minetest-mods
       , minetest
       }:
 
@@ -18,9 +16,9 @@ flip (
           ":"
           (map (mod: "${mod}/share/minetest/mods") mods);
       in
-      symlinkJoin {
+      pkgs.symlinkJoin {
         name = "minetest-with-mods";
-        buildInputs = [ makeWrapper ];
+        buildInputs = [ pkgs.makeWrapper ];
         paths = [
           minetest
         ] ++ mods;
