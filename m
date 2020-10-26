From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] libpulseaudio: fix build
Date: Mon, 26 Oct 2020 19:55:15 +0000
Message-ID: <101787.patch.910f0517dd3d@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787/commits/910f0517dd3d40769a0bb2839df98d3cef5bda21
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 58ff2cc70a7a..5b5d7d51262f 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation rec {
     soxr
     speexdsp
     tdb
+    sbc
+    gst_all_1.gst-plugins-base
+  ] ++ lib.optionals bluetoothSupport [
+    bluez5
   ] ++ lib.optionals stdenv.isLinux [
     dbus
     glib
@@ -113,15 +117,11 @@ stdenv.mkDerivation rec {
       alsaLib
       systemd
       udev
-    ] ++ lib.optionals bluetoothSupport [
-      bluez5
-      sbc
-    ]
-    ++ lib.optional airtunesSupport openssl
+    ] ++ lib.optional airtunesSupport openssl
     ++ lib.optional jackaudioSupport libjack2
     ++ lib.optional remoteControlSupport lirc
     ++ lib.optional zeroconfSupport avahi
-    ++ [ webrtc-audio-processing gst_all_1.gst-plugins-base ]
+    ++ [ webrtc-audio-processing ]
   );
 
   mesonFlags = [
