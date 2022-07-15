From: "Awkor" <19125153+Awkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-media-player: add optional dbus dependency
Date: Fri, 15 Jul 2022 09:04:21 +0000
Message-ID: <181587.patch.9f80c7486b81@nixpkgs.nixlore.dev>
In-Reply-To: <181587@nixpkgs.nixlore.dev>
References: <181587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181587/commits/9f80c7486b81c874994e4300fb4d6b29ab4f4a71
X-GitHub-Login: Awkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix

Update pkgs/applications/video/jellyfin-media-player/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/applications/video/jellyfin-media-player/default.nix

Co-authored-by: Alex Martens <alex@thinglab.org>
---
 pkgs/applications/video/jellyfin-media-player/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
index 0afd173debdb..4f2b4ef440f7 100644
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ b/pkgs/applications/video/jellyfin-media-player/default.nix
@@ -23,6 +23,7 @@
 , qtwebengine
 , qtx11extras
 , jellyfin-web
+, withDbus ? stdenv.isLinux, dbus
 }:
 
 mkDerivation rec {
@@ -74,6 +75,8 @@ mkDerivation rec {
     "-DCMAKE_BUILD_TYPE=Release"
     "-DQTROOT=${qtbase}"
     "-GNinja"
+  ] ++ lib.optionals (!withDbus) [
+    "-DLINUX_X11POWER=ON"
   ];
 
   preBuild = ''
