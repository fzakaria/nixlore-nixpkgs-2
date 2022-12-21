From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tvheadend: refactor
Date: Wed, 21 Dec 2022 16:00:52 +0000
Message-ID: <207118.patch.c211b4787e32@nixpkgs.nixlore.dev>
In-Reply-To: <207118@nixpkgs.nixlore.dev>
References: <207118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207118/commits/c211b4787e32bda82a995b61fe299404cd2657f8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Split off more nativeBuildInputs
- Create dedicated man output
- Prune dependencies
- Disable static builds for lots of codecs
- Enable parallel building
- Update meta
---
 pkgs/servers/tvheadend/default.nix | 89 +++++++++++++++++++++++-------
 1 file changed, 70 insertions(+), 19 deletions(-)

diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
index 4eec2ebd682c..b46588e41d7e 100644
--- a/pkgs/servers/tvheadend/default.nix
+++ b/pkgs/servers/tvheadend/default.nix
@@ -1,6 +1,27 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, makeWrapper, pkg-config
-, avahi, dbus, gettext, git, gnutar, gzip, bzip2, ffmpeg_4, libiconv, openssl, python3
-, v4l-utils, which, zlib }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+
+# buildtime
+, makeWrapper
+, pkg-config
+, python3
+, which
+
+# runtime
+, avahi
+, bzip2
+, dbus
+, ffmpeg
+, gettext
+, gnutar
+, gzip
+, libiconv
+, openssl
+, uriparser
+, zlib
+}:
 
 let
   version = "4.2.8";
@@ -22,12 +43,17 @@ in stdenv.mkDerivation {
   inherit version;
 
   src = fetchFromGitHub {
-    owner  = "tvheadend";
-    repo   = "tvheadend";
-    rev    = "v${version}";
+    owner = "tvheadend";
+    repo = "tvheadend";
+    rev = "v${version}";
     sha256 = "1xq059r2bplaa0nd0wkhw80jfwd962x0h5hgd7fz2yp6largw34m";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   patches = [
     # Pull upstream fix for -fno-common toolchain
     #   https://github.com/tvheadend/tvheadend/pull/1342
@@ -39,27 +65,51 @@ in stdenv.mkDerivation {
     })
   ];
 
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    python3
+    which
+  ];
+
   buildInputs = [
-    avahi dbus gettext git gnutar gzip bzip2 ffmpeg_4 libiconv openssl
-    which zlib
+    avahi
+    bzip2
+    dbus
+    ffmpeg
+    gettext
+    gzip
+    libiconv
+    openssl
+    uriparser
+    zlib
   ];
 
-  nativeBuildInputs = [ cmake makeWrapper pkg-config python3 ];
+  enableParallelBuilding = true;
 
-  NIX_CFLAGS_COMPILE = [ "-Wno-error=format-truncation" "-Wno-error=stringop-truncation" ];
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-error=format-truncation"
+    "-Wno-error=stringop-truncation"
+  ];
 
-  # disable dvbscan, as having it enabled causes a network download which
-  # cannot happen during build.  We now include the dtv-scan-tables ourselves
   configureFlags = [
+    # disable dvbscan, as having it enabled causes a network download which
+    # cannot happen during build.  We now include the dtv-scan-tables ourselves
     "--disable-dvbscan"
     "--disable-bintray_cache"
     "--disable-ffmpeg_static"
+    # incompatible with our libhdhomerun version
     "--disable-hdhomerun_client"
     "--disable-hdhomerun_static"
+    "--disable-libx264_static"
+    "--disable-libx265_static"
+    "--disable-libvpx_static"
+    "--disable-libtheora_static"
+    "--disable-libvorbis_static"
+    "--disable-libfdkaac_static"
+    "--disable-libmfx_static"
   ];
 
-  dontUseCmakeConfigure = true;
-
   preConfigure = ''
     patchShebangs ./configure
 
@@ -80,13 +130,14 @@ in stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "TV streaming server";
+    description = "TV streaming server and digital video recorder";
     longDescription = ''
-        Tvheadend is a TV streaming server and recorder for Linux, FreeBSD and Android
-        supporting DVB-S, DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and HDHomeRun as input sources.
-        Tvheadend offers the HTTP (VLC, MPlayer), HTSP (Kodi, Movian) and SAT>IP streaming.'';
+      Tvheadend is a TV streaming server for Linux supporting DVB-S,
+      DVB-S2, DVB-C, DVB-T, ATSC, IPTV,SAT>IP and other formats
+      through the unix pipe as input sources.
+    '';
     homepage = "https://tvheadend.org";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ simonvandel ];
   };
