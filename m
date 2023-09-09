From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add darwin supoprt to spotify-player
Date: Sat, 09 Sep 2023 01:30:57 +0000
Message-ID: <254146.patch.ed75a8bbdc8d@nixpkgs.nixlore.dev>
In-Reply-To: <254146@nixpkgs.nixlore.dev>
References: <254146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254146/commits/ed75a8bbdc8db70f68b26f34a128a2aa38e2d733
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 10 +++++
 .../audio/spotify-player/default.nix          | 40 ++++++++++++++-----
 2 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79cca0e7b090..2438999f1f90 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8281,6 +8281,16 @@
     githubId = 32305209;
     name = "John Children";
   };
+  johnhamelink = {
+    name = "John Hamelink";
+    email = "me@johnhame.link";
+    matrix = "@johnamelink:matrix.org";
+    github = "johnhamelink";
+    githubId = 101739;
+      keys = [{
+        "fingerprint" = "F98B 7F37 E9EF 3FCC 0ED8 0715 153D DFE9 A54A 9A4C";
+      }];
+  };
   johnmh = {
     email = "johnmh@openblox.org";
     github = "JohnMH";
diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
index 963cbe3252ea..f6ec52e1012b 100644
--- a/pkgs/applications/audio/spotify-player/default.nix
+++ b/pkgs/applications/audio/spotify-player/default.nix
@@ -1,9 +1,13 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, fixDarwinDylibNames
+, stdenv
+, darwin
 , pkg-config
 , openssl
 , cmake
+
 # deps for audio backends
 , alsa-lib
 , libpulseaudio
@@ -26,7 +30,7 @@
 , withSixel ? true
 }:
 
-assert lib.assertOneOf "withAudioBackend" withAudioBackend [ "" "alsa" "pulseaudio" "rodio" "portaudio" "jackaudio" "rodiojack" "sdl" "gstreamer" ];
+assert lib.assertOneOf "withAudioBackend" withAudioBackend [ "" "pulseaudio" "rodio" "portaudio" "jackaudio" "rodiojack" "sdl" "gstreamer" ];
 
 rustPlatform.buildRustPackage rec {
   pname = "spotify-player";
@@ -44,22 +48,40 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
     cmake
-  ];
+  ]
+    ++ lib.optionals stdenv.isDarwin [
+      fixDarwinDylibNames rustPlatform.bindgenHook
+    ];
 
   buildInputs = [
     openssl
-    dbus
-    fontconfig
   ]
     ++ lib.optionals withSixel [ libsixel ]
     ++ lib.optionals (withAudioBackend == "alsa") [ alsa-lib ]
     ++ lib.optionals (withAudioBackend == "pulseaudio") [ libpulseaudio ]
-    ++ lib.optionals (withAudioBackend == "rodio") [ alsa-lib ]
+    ++ lib.optionals (withAudioBackend == "rodio" && stdenv.isLinux) [ alsa-lib ]
     ++ lib.optionals (withAudioBackend == "portaudio") [ portaudio ]
-    ++ lib.optionals (withAudioBackend == "jackaudio") [ libjack2 ]
-    ++ lib.optionals (withAudioBackend == "rodiojack") [ alsa-lib libjack2 ]
+    ++ lib.optionals (withAudioBackend == "jackaudio" || withAudioBackend == "rodiojack") [ libjack2 ]
+    ++ lib.optionals (withAudioBackend == "rodiojack" && stdenv.isLinux) [ alsa-lib ]
     ++ lib.optionals (withAudioBackend == "sdl") [ SDL2 ]
-    ++ lib.optionals (withAudioBackend == "gstreamer") [ gst_all_1.gstreamer gst_all_1.gst-devtools gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good ];
+    ++ lib.optionals (withAudioBackend == "gstreamer") [ gst_all_1.gstreamer gst_all_1.gst-devtools gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good ]
+    ++ lib.optionals stdenv.isLinux [
+      fontconfig
+      dbus
+    ]
+    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+      Cocoa AppKit Security AudioUnit MediaPlayer
+    ]);
+
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    # TODO: Figure out why fixDarwinDylibNames isn't doing this. Is it
+    #       because the filename is different?
+
+    # Get full path for the lib with "~+"
+    for lib in $(find ~+ -name "libsixel*.dylib"); do
+        install_name_tool -change $lib ${libsixel}/lib/libsixel.dylib $out/bin/spotify_player
+    done
+  '';
 
   buildNoDefaultFeatures = true;
 
@@ -79,6 +101,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/aome510/spotify-player/releases/tag/v${version}";
     mainProgram = "spotify_player";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya xyven1 ];
+    maintainers = with lib.maintainers; [ dit7ya xyven1 johnhamelink ];
   };
 }
