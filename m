From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inboxer: 1.2.1 -> 1.3.2
Date: Wed, 18 Nov 2020 16:24:59 +0000
Message-ID: <104183.patch.2940ad3a68b2@nixpkgs.nixlore.dev>
In-Reply-To: <104183@nixpkgs.nixlore.dev>
References: <104183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104183/commits/2940ad3a68b256a95eca8915bfc5cd7b4a304d8f
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes missing gtk3 dependency and closes #103878 because this updates
directly to the last version.
---
 pkgs/applications/networking/mailreaders/inboxer/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/inboxer/default.nix b/pkgs/applications/networking/mailreaders/inboxer/default.nix
index a11e57636993..9ba766b9d776 100644
--- a/pkgs/applications/networking/mailreaders/inboxer/default.nix
+++ b/pkgs/applications/networking/mailreaders/inboxer/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, binutils, patchelf, makeWrapper
-, expat, xorg, gdk-pixbuf, glib, gnome2, cairo, atk, freetype, pango
+, expat, xorg, gdk-pixbuf, glib, gnome2, gnome3, cairo, atk, freetype, pango
 , fontconfig, dbus, nss, nspr, gtk2-x11, alsaLib, cups, libpulseaudio, udev }:
 
 stdenv.mkDerivation rec {
   pname = "inboxer";
-  version = "1.2.1";
+  version = "1.3.2";
 
   meta = with stdenv.lib; {
     description = "Unofficial, free and open-source Google Inbox Desktop App";
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
       glib
       pango
       gnome2.GConf
+      gnome3.gtk
       expat
       stdenv.cc.cc.lib
       libpulseaudio
