From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brasero: added cdrtools dependency
Date: Fri, 03 Jul 2020 08:16:11 +0000
Message-ID: <92143.patch.8e818ff49da5@nixpkgs.nixlore.dev>
In-Reply-To: <92143@nixpkgs.nixlore.dev>
References: <92143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92143/commits/8e818ff49da57132a5998e832a2908c335ba5e57
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/brasero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/cd-dvd/brasero/default.nix b/pkgs/tools/cd-dvd/brasero/default.nix
index cdc198873337..6182f236a34c 100644
--- a/pkgs/tools/cd-dvd/brasero/default.nix
+++ b/pkgs/tools/cd-dvd/brasero/default.nix
@@ -1,11 +1,11 @@
 { stdenv, lib, fetchurl, pkgconfig, gtk3, itstool, gst_all_1, libxml2, libnotify
 , libcanberra-gtk3, intltool, dvdauthor, libburn, libisofs
-, vcdimager, wrapGAppsHook, hicolor-icon-theme }:
+, vcdimager, wrapGAppsHook, hicolor-icon-theme, cdrtools }:
 
 let
   major = "3.12";
   minor = "2";
-  binpath = lib.makeBinPath [ dvdauthor vcdimager ];
+  binpath = lib.makeBinPath [ dvdauthor vcdimager cdrtools ];
 
 in stdenv.mkDerivation rec {
   version = "${major}.${minor}";
