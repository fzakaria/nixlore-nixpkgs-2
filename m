From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Apply suggestions from code review
Date: Tue, 13 Apr 2021 21:34:42 +0000
Message-ID: <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
In-Reply-To: <119367@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367/commits/ba556122ca139e1d69d2fa20b0179bce4fa7998d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/spotify/spotify-adblock.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/spotify/spotify-adblock.nix b/pkgs/applications/audio/spotify/spotify-adblock.nix
index e5053cb46153..3610c62bac25 100644
--- a/pkgs/applications/audio/spotify/spotify-adblock.nix
+++ b/pkgs/applications/audio/spotify/spotify-adblock.nix
@@ -1,7 +1,7 @@
-{ fetchFromGitHub, spotify, spotify-unwrapped,
-  gtk3, libxkbcommon, # spotify-unwrapped-1.1.55.498
+{ fetchFromGitHub, spotify, spotify-unwrapped
+, gtk3, libxkbcommon # spotify-unwrapped-1.1.55.498
   # copy paste from spotify/default.nix:
-  fetchurl, lib, stdenv, squashfsTools, xorg, alsaLib, makeWrapper, openssl, freetype
+, fetchurl, lib, stdenv, squashfsTools, xorg, alsaLib, makeWrapper, openssl, freetype
 , glib, pango, cairo, atk, gdk-pixbuf, gtk2, cups, nspr, nss, libpng, libnotify
 , libgcrypt, systemd, fontconfig, dbus, expat, ffmpeg_3, curl, zlib, gnome3
 , at-spi2-atk, at-spi2-core, libpulseaudio, libdrm, mesa
@@ -14,8 +14,7 @@ let
   # 520: 0000000000000000     0 FUNC    GLOBAL DEFAULT  UND [...]@CURL_GNUTLS_3 (19)
 
   # copy paste from spotify/default.nix:
-  deps =
-    [
+  deps = [
     alsaLib
     atk
     at-spi2-atk
