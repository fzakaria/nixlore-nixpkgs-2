From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] citrix_workspace: drop support for gstreamer 0.10
Date: Wed, 17 Jun 2020 21:40:26 +0000
Message-ID: <90692.patch.77130ba51580@nixpkgs.nixlore.dev>
In-Reply-To: <90692@nixpkgs.nixlore.dev>
References: <90692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90692/commits/77130ba51580ed4c9308d359d8406868e3e08228
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://support.citrix.com/article/CTX224988
cc #39975
---
 .../networking/remote/citrix-workspace/generic.nix    | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index a473c19091e9..36ae194a165a 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -1,7 +1,7 @@
 { stdenv, requireFile, makeWrapper, autoPatchelfHook, wrapGAppsHook, which, more
 , file, atk, alsaLib, cairo, fontconfig, gdk-pixbuf, glib, gnome3, gtk2-x11, gtk3
-, heimdal, krb5, libsoup, libvorbis, speex, openssl, zlib, xorg, pango, gtk2, gstreamer
-, gst-plugins-base, gnome2, nss, nspr, gtk_engines, freetype, dconf, libpng12, libxml2
+, heimdal, krb5, libsoup, libvorbis, speex, openssl, zlib, xorg, pango, gtk2
+, gnome2, nss, nspr, gtk_engines, freetype, dconf, libpng12, libxml2
 , libjpeg, libredirect, tzdata, cacert, systemd, libcxxabi, libcxx, e2fsprogs, symlinkJoin
 
 , homepage, version, prefix, hash
@@ -72,8 +72,6 @@ stdenv.mkDerivation rec {
     gdk-pixbuf
     gnome2.gtkglext
     gnome3.webkitgtk
-    gst-plugins-base
-    gstreamer
     gtk2
     gtk2-x11
     gtk3
@@ -170,6 +168,11 @@ stdenv.mkDerivation rec {
     rm $out/opt/citrix-icaclient/lib/ctxjpeg_fb_8.so
     rm $out/opt/citrix-icaclient/lib/UIDialogLibWebKit.so
 
+    # We support only Gstreamer 1.0
+    rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so}
+    ln -sf $ICAInstDir/util/gst_play1.0 $ICAInstDir/util/gst_play
+    ln -sf $ICAInstDir/util/gst_read1.0 $ICAInstDir/util/gst_read
+
     echo "We arbitrarily set the timezone to UTC. No known consequences at this point."
     echo UTC > "$ICAInstDir/timezone"
 
