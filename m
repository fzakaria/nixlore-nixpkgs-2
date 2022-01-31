From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] portaudio: build with JACK on linux
Date: Mon, 31 Jan 2022 18:43:12 +0000
Message-ID: <157561.patch.36ba3e49d7e0@nixpkgs.nixlore.dev>
In-Reply-To: <157561@nixpkgs.nixlore.dev>
References: <157561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157561/commits/36ba3e49d7e08a5640a04c6537d204b1bfb25fce
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index c1c76a900175..7f833acd250f 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , alsa-lib
 , pkg-config
+, jack2
 , AudioUnit
 , AudioToolbox
 , CoreAudio
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = lib.optional (!stdenv.isDarwin) alsa-lib;
+  buildInputs = lib.optionals (!stdenv.isDarwin) [ alsa-lib jack2 ];
 
   configureFlags = [ "--disable-mac-universal" "--enable-cxx" ];
 
