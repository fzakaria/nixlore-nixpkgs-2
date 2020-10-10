From: "AlexGoico" <alexegoico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-play-music-desktop-player: copy icons
Date: Sat, 10 Oct 2020 23:38:57 +0000
Message-ID: <100186.patch.3491c1c4aeb1@nixpkgs.nixlore.dev>
In-Reply-To: <100186@nixpkgs.nixlore.dev>
References: <100186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100186/commits/3491c1c4aeb12d3d5e97cd5602974a289ed106dd
X-GitHub-Login: AlexGoico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icons need to be copied over to correct directories in order for
share's .desktop to function.
---
 .../audio/google-play-music-desktop-player/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
index 509d3ddcf751..d947f29f48ea 100644
--- a/pkgs/applications/audio/google-play-music-desktop-player/default.nix
+++ b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
@@ -72,6 +72,16 @@ stdenv.mkDerivation {
       --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath deps}"
   '';
 
+  postInstall = ''
+    # create desktop icons
+    for size in 16 32 48 64 72 96 128 192 512 1024; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert -resize "$size"x"$size" \
+        $out/share/pixmaps/google-play-music-desktop-player.png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/google-play-music-desktop-player.png
+    done
+  '';
+
   meta = {
     homepage = "https://www.googleplaymusicdesktopplayer.com/";
     description = "A beautiful cross platform Desktop Player for Google Play Music";
