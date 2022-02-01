From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam/steam-fhs: add gnome2.pango
Date: Tue, 01 Feb 2022 00:57:07 +0000
Message-ID: <157620.patch.e1fa4b48afc2@nixpkgs.nixlore.dev>
In-Reply-To: <157620@nixpkgs.nixlore.dev>
References: <157620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157620/commits/e1fa4b48afc275f393f244e1a7c04cbf823e88b2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix dota, which needs libpangoft2-1.0.so
---
 pkgs/games/steam/fhsenv.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 8c379959ad8b..9ea8ec08ce00 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -85,6 +85,9 @@ in buildFHSUserEnv rec {
     steamPackages.steam
     # License agreement
     gnome.zenity
+
+    # Dota
+    gnome2.pango
   ] ++ commonTargetPkgs pkgs;
 
   multiPkgs = pkgs: with pkgs; [
