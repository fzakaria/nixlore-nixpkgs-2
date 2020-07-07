From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/47] deepin.deepin-movie-reborn: 5.0.0 -> 5.7.6.29
Date: Tue, 07 Jul 2020 19:35:54 +0000
Message-ID: <92625.patch.42be6b7f240b@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/42be6b7f240bc7c600b28df991ab4bb317c4b5d5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-movie-reborn/default.nix    | 48 +++++++++++++------
 1 file changed, 33 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-movie-reborn/default.nix b/pkgs/desktops/deepin/deepin-movie-reborn/default.nix
index 68daffb0d157..baf4b186e4bd 100644
--- a/pkgs/desktops/deepin/deepin-movie-reborn/default.nix
+++ b/pkgs/desktops/deepin/deepin-movie-reborn/default.nix
@@ -3,46 +3,52 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
-, pkgconfig
+, pkg-config
 , qttools
 , qtx11extras
-, dtkcore
 , dtkwidget
+, qt5integration
+, glib
 , ffmpeg_3
 , ffmpegthumbnailer
+, gsettings-qt
 , mpv
 , pulseaudio
 , libdvdnav
 , libdvdread
 , xorg
 , deepin
+, wrapGAppsHook
 }:
 
 mkDerivation rec {
   pname = "deepin-movie-reborn";
-  version = "5.0.0";
+  version = "5.7.6.29";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0cly8q0514a58s3h3wsvx9yxar7flz6i2q8xkrkfjias22b3z7b0";
+    sha256 = "1780hazkgz4imiy3d8pl22laasvys46rddh7ijzwsvi8b5dx02wm";
   };
 
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [
     cmake
-    pkgconfig
+    pkg-config
     qttools
+    glib
+    wrapGAppsHook
     deepin.setupHook
   ];
 
   buildInputs = [
-    dtkcore
     dtkwidget
+    qt5integration
     ffmpeg_3
     ffmpegthumbnailer
+    gsettings-qt
     libdvdnav
     libdvdread
     mpv
@@ -54,25 +60,37 @@ mkDerivation rec {
     xorg.xcbproto
   ];
 
-  patches = [
-    # fix: build failed if cannot find dtk-settings tool
-    (fetchpatch {
-      url = "https://github.com/linuxdeepin/deepin-movie-reborn/commit/fbb307b.patch";
-      sha256 = "0915za0khki0729rvcfpxkh6vxhqwc47cgcmjc90kfq1004221vx";
-    })
-  ];
-
   NIX_LDFLAGS = "-ldvdnav";
 
   postPatch = ''
     searchHardCodedPaths  # debugging
 
-    sed -i src/libdmr/libdmr.pc.in -e "s,/usr,$out," -e 's,libdir=''${prefix}/,libdir=,'
+    substituteInPlace src/libdmr/libdmr.pc.in \
+      --replace /usr $out \
+      --replace 'libdir=''${prefix}/' 'libdir='
+
+    substituteInPlace src/CMakeLists.txt \
+      --replace /usr $out
 
     substituteInPlace src/deepin-movie.desktop \
       --replace "Exec=deepin-movie" "Exec=$out/bin/deepin-movie"
   '';
 
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}
+
+    gappsWrapperArgs+=(
+      "''${qtWrapperArgs[@]}"
+    )
+  '';
+
+  postFixup = ''
+    searchHardCodedPaths $out  # debugging
+    searchHardCodedPaths $dev  # debugging
+  '';
+
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
