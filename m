From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] workspaces WIP
Date: Mon, 28 Aug 2023 14:03:51 +0000
Message-ID: <251976.patch.421117279fbe@nixpkgs.nixlore.dev>
In-Reply-To: <251976@nixpkgs.nixlore.dev>
References: <251976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251976/commits/421117279fbe1ca1722b8a648a28966e5c28d112
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/aws-workspaces/default.nix         | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
index c20de7dec212b..d0cf4a5839a0b 100644
--- a/pkgs/applications/networking/remote/aws-workspaces/default.nix
+++ b/pkgs/applications/networking/remote/aws-workspaces/default.nix
@@ -1,6 +1,7 @@
 { stdenv, lib
 , makeWrapper, dpkg, fetchurl, autoPatchelfHook
-, curl, libkrb5, lttng-ust, libpulseaudio, gtk3, openssl, icu70, webkitgtk, librsvg, gdk-pixbuf, libsoup, glib-networking, graphicsmagick_q16, libva, libusb1, hiredis, pcsclite, jbigkit, libvdpau
+, curl, libkrb5, lttng-ust, libpulseaudio, gtk3, openssl, icu70, webkitgtk, librsvg, gdk-pixbuf, libsoup, glib-networking, graphicsmagick_q16, libva, libusb1, hiredis, pcsclite, jbigkit, libtiff, libvdpau
+, ffmpeg_6, lmdb, protobufc, zlib
 }:
 
 stdenv.mkDerivation rec {
@@ -46,19 +47,22 @@ stdenv.mkDerivation rec {
     pcsclite
     jbigkit
     libvdpau
+    libtiff
+    ffmpeg_6.lib
+    lmdb
+    protobufc
+    zlib
   ];
 
   unpackPhase = ''
     ${dpkg}/bin/dpkg -x $src $out
-  '';
-
-  preFixup = ''
-    patchelf --replace-needed libjbig.so.0 libjbig.so $out/bin/workspacesclient/dcv/libtiff.so.6
+    rm -rf $out/usr/lib/x86_64-linux-gnu/workspacesclient/dcv/g*
+    rm -rf $out/usr/lib/x86_64-linux-gnu/workspacesclient/dcv/lib[acefghjlnoptz]*
+    ls -alR $out
   '';
 
   installPhase = ''
     mkdir -p $out/bin $out/lib
-    mv $out/usr/lib/x86_64-linux-gnu/* $out/lib
     rm -rf $out/opt
 
     wrapProgram $out/usr/bin/workspacesclient \
@@ -66,7 +70,7 @@ stdenv.mkDerivation rec {
       --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
       --set GIO_EXTRA_MODULES "${glib-networking.out}/lib/gio/modules"
 
-    mv $out/lib/workspacesclient $out/bin
+    mv $out/usr/bin/workspacesclient $out/bin/workspacesclient
   '';
 
   meta = with lib; {
@@ -76,5 +80,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ]; # TODO Mac support
     maintainers = with maintainers; [ mausch dylanmtaylor ];
+    mainProgram = "workspacesclient";
   };
 }
