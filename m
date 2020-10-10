From: "AlexGoico" <alexegoico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-play-music-desktop-player: add imagemagick
Date: Sat, 10 Oct 2020 23:38:58 +0000
Message-ID: <100186.patch.cd0d9c425274@nixpkgs.nixlore.dev>
In-Reply-To: <100186@nixpkgs.nixlore.dev>
References: <100186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100186/commits/cd0d9c425274c4a0441d6111ee8dcae12672866d
X-GitHub-Login: AlexGoico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add imagemagick for convert in previous commit
---
 .../audio/google-play-music-desktop-player/default.nix       | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
index d947f29f48ea..cc173b1dc135 100644
--- a/pkgs/applications/audio/google-play-music-desktop-player/default.nix
+++ b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
@@ -1,6 +1,6 @@
 { stdenv, alsaLib, atk, at-spi2-atk, cairo, cups, dbus, dpkg, expat, fontconfig, freetype
-, fetchurl, GConf, gdk-pixbuf, glib, gtk2, gtk3, libpulseaudio, makeWrapper, nspr
-, nss, pango, udev, xorg
+, fetchurl, GConf, gdk-pixbuf, glib, gtk2, gtk3, imagemagick, libpulseaudio, makeWrapper
+, nspr, nss, pango, udev, xorg
 }:
 
 let
@@ -54,6 +54,7 @@ stdenv.mkDerivation {
 
   dontBuild = true;
   buildInputs = [ dpkg makeWrapper ];
+  nativeBuildInputs = [ imagemagick ];
 
   unpackPhase = ''
     dpkg -x $src .
