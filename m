From: "Robin Mattheussen" <me@romatthe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluidsynth: include libpipewire for pipewire audio driver
Date: Fri, 07 Apr 2023 00:03:39 +0000
Message-ID: <225076.patch.ed137bde8275@nixpkgs.nixlore.dev>
In-Reply-To: <225076@nixpkgs.nixlore.dev>
References: <225076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225076/commits/ed137bde82757ea3edf0693e6877edc89953bde6
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fluidsynth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
index 34329fb2ea84..85effb49c164 100644
--- a/pkgs/applications/audio/fluidsynth/default.nix
+++ b/pkgs/applications/audio/fluidsynth/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, buildPackages, pkg-config, cmake
-, alsa-lib, glib, libjack2, libsndfile, libpulseaudio
+, alsa-lib, glib, libjack2, libsndfile, libpulseaudio, pipewire
 , AppKit, AudioUnit, CoreAudio, CoreMIDI, CoreServices
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ buildPackages.stdenv.cc pkg-config cmake ];
 
   buildInputs = [ glib libsndfile libjack2 ]
-    ++ lib.optionals stdenv.isLinux [ alsa-lib libpulseaudio ]
+    ++ lib.optionals stdenv.isLinux [ alsa-lib libpulseaudio pipewire ]
     ++ lib.optionals stdenv.isDarwin [ AppKit AudioUnit CoreAudio CoreMIDI CoreServices ];
 
   cmakeFlags = [
