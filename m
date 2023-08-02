From: "Alex Whitt" <alex.joseph.whitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: make steam.desktop runnable (Fixes SteamVR app launching issue)
Date: Wed, 02 Aug 2023 13:55:03 +0000
Message-ID: <246786.patch.f200b09e663e@nixpkgs.nixlore.dev>
In-Reply-To: <246786@nixpkgs.nixlore.dev>
References: <246786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246786/commits/f200b09e663e40145905d0ed6e17d79051a04cd8
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/games/steam/steam.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/steam/steam.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 13d63117b7f8..c93e217344ba 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -37,6 +37,8 @@ in stdenv.mkDerivation {
     # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
     rm $out/share/applications/steam.desktop
     sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
+    # required by SteamVR app
+    chmod +x $out/share/applications/steam.desktop
   '';
 
   meta = with lib; {
