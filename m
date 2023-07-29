From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xine-lib: 1.2.11 -> 1.2.13
Date: Sat, 29 Jul 2023 16:33:17 +0000
Message-ID: <246070.patch.353ebe6c8fea@nixpkgs.nixlore.dev>
In-Reply-To: <246070@nixpkgs.nixlore.dev>
References: <246070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246070/commits/353ebe6c8fea72290507f907a1c4f7026367788b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/xine/lib.nix | 56 ++++++++++++++--------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/video/xine/lib.nix b/pkgs/applications/video/xine/lib.nix
index 837cc0d48b57..bde01d640254 100644
--- a/pkgs/applications/video/xine/lib.nix
+++ b/pkgs/applications/video/xine/lib.nix
@@ -1,14 +1,17 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , aalib
 , alsa-lib
-, autoconf
-, ffmpeg_4
+, autoreconfHook
+, ffmpeg
 , flac
 , libGL
 , libGLU
+, libX11
+, libXext
+, libXinerama
+, libXv
 , libcaca
 , libcdio
 , libmng
@@ -17,45 +20,41 @@
 , libtheora
 , libv4l
 , libvorbis
+, libxcb
 , ncurses
 , perl
 , pkg-config
 , speex
 , vcdimager
-, xorg
 , zlib
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xine-lib";
-  version = "1.2.11";
+  version = "1.2.13";
 
   src = fetchurl {
-    url = "mirror://sourceforge/xine/xine-lib-${version}.tar.xz";
-    sha256 = "sha256-71GyHRDdoQRfp9cRvZFxz9rwpaKHQjO88W/98o7AcAU=";
+    url = "mirror://sourceforge/xine/xine-lib-${finalAttrs.version}.tar.xz";
+    hash = "sha256-XxDW1xikpRwX7RsysDHU+bgLBh6CdlNbK+MeWsS3Xm8=";
   };
 
-  patches = [
-    # Fix build with libcaca 0.99.beta20 ; remove for xine-lib 1.2.12
-    (fetchpatch {
-      name = "xine-lib-libcaca-0.99.beta20-fix.patch";
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/209ae10d59d29c13633b75aa327cf937f3ff0725/trunk/010-xine-lib-libcaca-0.99.beta20-fix.patch";
-      sha256 = "088141x1yp84y09x3s01v21yzas2bwavxz9v30z5hyq6c3syrmgr";
-    })
-  ];
-
   nativeBuildInputs = [
-    autoconf
-    pkg-config
+    autoreconfHook
     perl
+    pkg-config
   ];
+
   buildInputs = [
     aalib
     alsa-lib
-    ffmpeg_4 # xine-lib 1.2.12 should support ffmpeg_5
+    ffmpeg
     flac
     libGL
     libGLU
+    libX11
+    libXext
+    libXinerama
+    libXv
     libcaca
     libcdio
     libmng
@@ -64,29 +63,28 @@ stdenv.mkDerivation rec {
     libtheora
     libv4l
     libvorbis
+    libxcb
     ncurses
     perl
     speex
     vcdimager
     zlib
-  ] ++ (with xorg; [
     libX11
     libXext
     libXinerama
     libXv
     libxcb
-  ]);
+  ];
 
   enableParallelBuilding = true;
 
-  NIX_LDFLAGS = "-lxcb-shm";
-
+  env.NIX_LDFLAGS = "-lxcb-shm";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://xine.sourceforge.net/";
     description = "A high-performance, portable and reusable multimedia playback engine";
-    license = with licenses; [ gpl2Plus lgpl2Plus ];
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
   };
-}
+})
