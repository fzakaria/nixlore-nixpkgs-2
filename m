From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cava: add SDL, libGL, and pipewire libs during build and autoconf archive for opengl detection
Date: Fri, 18 Aug 2023 10:26:15 +0000
Message-ID: <249930.patch.8a106b44eb47@nixpkgs.nixlore.dev>
In-Reply-To: <249930@nixpkgs.nixlore.dev>
References: <249930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249930/commits/8a106b44eb47b4ae5556167f8aab0f5e4ed6b8b6
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index eb0c765d2d3c..3acc83d6a65e 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -2,14 +2,18 @@
 , stdenv
 , fetchFromGitHub
 , autoreconfHook
+, autoconf-archive
 , alsa-lib
 , fftw
 , iniparser
 , libpulseaudio
+, pipewire
 , ncurses
 , pkgconf
 , SDL2
+, libGL
 , withSDL2 ? false
+, withPipewire ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -29,10 +33,16 @@ stdenv.mkDerivation rec {
     libpulseaudio
     ncurses
     iniparser
-  ]++ lib.optional withSDL2 SDL2;
+  ] ++ lib.optionals withSDL2 [
+    SDL2
+    libGL
+  ] ++ lib.optionals withPipewire [
+    pipewire
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
+    autoconf-archive
     pkgconf
   ];
 
