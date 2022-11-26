From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minetest: put the app in $out/Applications/ to let it appear in /Applications/
Date: Sat, 26 Nov 2022 14:05:41 +0000
Message-ID: <203074.patch.8a892ef88376@nixpkgs.nixlore.dev>
In-Reply-To: <203074@nixpkgs.nixlore.dev>
References: <203074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203074/commits/8a892ef88376036225c910276712536ce9139bd1
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index 57515685a760..98fbc9051d1d 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -113,6 +113,9 @@ let
       mkdir -pv $out/share/minetest/games/minetest_game/
       cp -rv ${sources.data}/* $out/share/minetest/games/minetest_game/
       patchShebangs $out
+    '' + lib.optionalString stdenv.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/minetest.app $out/Applications
     '';
 
     meta = with lib; {
