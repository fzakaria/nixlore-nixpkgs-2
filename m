From: "Xyven1" <maritimus987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add build options for spotify-player, update desc
Date: Sat, 25 Feb 2023 17:09:14 +0000
Message-ID: <218285.patch.e20b554733f5@nixpkgs.nixlore.dev>
In-Reply-To: <218285@nixpkgs.nixlore.dev>
References: <218285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218285/commits/e20b554733f5e363f3292a7a795067840d8b0299
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/spotify-player/default.nix          | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
index 2330d9c27972..2d9b28719a58 100644
--- a/pkgs/applications/audio/spotify-player/default.nix
+++ b/pkgs/applications/audio/spotify-player/default.nix
@@ -7,6 +7,15 @@
 , alsa-lib
 , dbus
 , fontconfig
+
+# build options
+, withStreaming ? true
+, withAudioBackend ? "rodio"
+, withMediaControl ? true
+, withLyrics ? false
+, withImage ? false
+, withNotify ? false
+, withSixel ? false
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -36,18 +45,20 @@ rustPlatform.buildRustPackage rec {
 
   buildNoDefaultFeatures = true;
 
-  buildFeatures = [
-    "rodio-backend"
-    "media-control"
-    "image"
-    "lyric-finder"
-  ];
+  buildFeatures = [ ]
+    ++ lib.optionals withStreaming [ "streaming" ]
+    ++ lib.optionals (withAudioBackend != "") [ "${withAudioBackend}-backend" ]
+    ++ lib.optionals withMediaControl [ "media-control" ]
+    ++ lib.optionals withLyrics [ "lyric-finder" ]
+    ++ lib.optionals withImage [ "image" ]
+    ++ lib.optionals withNotify [ "notify" ]
+    ++ lib.optionals withSixel [ "sixel" ];
 
   meta = with lib; {
-    description = "A command driven spotify player";
+    description = "A fast, easy to use, and configurable terminal music player";
     homepage = "https://github.com/aome510/spotify-player";
     mainProgram = "spotify_player";
     license = licenses.mit;
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with maintainers; [ dit7ya Xyven1 ];
   };
 }
