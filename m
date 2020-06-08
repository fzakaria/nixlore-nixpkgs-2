From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fix factorio mod resolution
Date: Mon, 08 Jun 2020 12:06:43 +0000
Message-ID: <89799.patch.e1db86673173@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799/commits/e1db866731733626f6c5f7e0ab6e283f4e9f5cae
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/mods.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/factorio/mods.nix b/pkgs/games/factorio/mods.nix
index e1a574f9b1b5..12b53441dbde 100644
--- a/pkgs/games/factorio/mods.nix
+++ b/pkgs/games/factorio/mods.nix
@@ -31,8 +31,10 @@ let
       (
         v:
           let
-            deps = map (s: head (splitString " " s)) (filter isRequiredDependency v.dependencies);
-            optionalDeps = map (s: findFirst (e: e != "?") (split " " s)) (filter isOptionalDependency v.dependencies);
+            depNames = map (s: head (splitString " " s)) (filter isRequiredDependency v.dependencies);
+            deps = map (dep: mods."${dep}") depNames;
+            optionalDepNames = map (s: findFirst (e: e != "?") (split " " s)) (filter isOptionalDependency v.dependencies);
+            optionalDeps = map (dep: mods."${dep}") optionalDepNames;
           in
             {
               inherit (v) name;
