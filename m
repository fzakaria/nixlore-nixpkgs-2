From: "sam" <bossley.samuel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncspot: add withShareClipboard option
Date: Mon, 16 Jan 2023 02:22:43 +0000
Message-ID: <211012.patch.8dc48ac83050@nixpkgs.nixlore.dev>
In-Reply-To: <211012@nixpkgs.nixlore.dev>
References: <211012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211012/commits/8dc48ac830503c69b3e7659a9fd54099ff73ecb5
X-GitHub-Login: bossley9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncspot/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/ncspot/default.nix b/pkgs/applications/audio/ncspot/default.nix
index c15f6b9c14e1..e2a5f9f549cf 100644
--- a/pkgs/applications/audio/ncspot/default.nix
+++ b/pkgs/applications/audio/ncspot/default.nix
@@ -3,6 +3,7 @@
 , withPulseAudio ? false, libpulseaudio
 , withPortAudio ? false, portaudio
 , withMPRIS ? false, dbus
+, withShareClipboard ? false, xorg, python3
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,21 +19,24 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-gVXH2pFtyMfYkCqda9NrqOgczvmxiWHe0zArJfnnrgE=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ]
+    ++ lib.optional withShareClipboard python3;
 
   buildInputs = [ ncurses ]
     ++ lib.optional stdenv.isLinux openssl
     ++ lib.optional withALSA alsa-lib
     ++ lib.optional withPulseAudio libpulseaudio
     ++ lib.optional withPortAudio portaudio
-    ++ lib.optional withMPRIS dbus;
+    ++ lib.optional withMPRIS dbus
+    ++ lib.optional withShareClipboard xorg.libxcb;
 
   buildNoDefaultFeatures = true;
   buildFeatures = [ "cursive/pancurses-backend" ]
     ++ lib.optional withALSA "alsa_backend"
     ++ lib.optional withPulseAudio "pulseaudio_backend"
     ++ lib.optional withPortAudio "portaudio_backend"
-    ++ lib.optional withMPRIS "mpris";
+    ++ lib.optional withMPRIS "mpris"
+    ++ lib.optional withShareClipboard "share_clipboard";
 
   doCheck = false;
 
