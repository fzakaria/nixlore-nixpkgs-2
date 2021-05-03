From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluidsynth: 2.0.6 -> 2.2.0
Date: Mon, 03 May 2021 05:56:50 +0000
Message-ID: <121565.patch.171f0f79fa7c@nixpkgs.nixlore.dev>
In-Reply-To: <121565@nixpkgs.nixlore.dev>
References: <121565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121565/commits/171f0f79fa7cdb2b02bce8f69a1739e5d8c9bf64
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/fluidsynth/default.nix | 88 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  8 +-
 2 files changed, 51 insertions(+), 45 deletions(-)

diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
index a1fee315d44b..4deac7eb4bf8 100644
--- a/pkgs/applications/audio/fluidsynth/default.nix
+++ b/pkgs/applications/audio/fluidsynth/default.nix
@@ -1,48 +1,52 @@
-{ stdenv, lib, fetchFromGitHub, pkg-config, cmake
-, alsaLib, glib, libjack2, libsndfile, libpulseaudio
-, AudioUnit, CoreAudio, CoreMIDI, CoreServices
-, version ? "2"
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, cmake
+, alsaLib
+, glib
+, libjack2
+, libsndfile
+, libpulseaudio
+, AudioUnit
+, CoreAudio
+, CoreMIDI
+, CoreServices
 }:
 
 let
-  versionMap = {
-    "1" = {
-      fluidsynthVersion = "1.1.11";
-      sha256 = "0n75jq3xgq46hfmjkaaxz3gic77shs4fzajq40c8gk043i84xbdh";
+  generic = version: sha256:
+    stdenv.mkDerivation rec {
+      pname = "fluidsynth";
+      inherit version;
+
+      src = fetchFromGitHub {
+        owner = "FluidSynth";
+        repo = "fluidsynth";
+        rev = "v${version}";
+        inherit sha256;
+      };
+
+      nativeBuildInputs = [ pkg-config cmake ];
+
+      buildInputs = [ glib libsndfile libpulseaudio libjack2 ]
+        ++ lib.optionals stdenv.isLinux [ alsaLib ]
+        ++ lib.optionals stdenv.isDarwin [ AudioUnit CoreAudio CoreMIDI CoreServices ];
+
+      cmakeFlags = [ "-Denable-framework=off" ];
+
+      meta = with lib; {
+        description = "Real-time software synthesizer based on the SoundFont 2 specifications";
+        homepage = "https://www.fluidsynth.org";
+        license = licenses.lgpl21Plus;
+        maintainers = with maintainers; [ goibhniu lovek323 ];
+        platforms = platforms.unix;
+      };
     };
-    "2" = {
-      fluidsynthVersion = "2.0.6";
-      sha256 = "0nas9pp9r8rnziznxm65x2yzf1ryg98zr3946g0br3s38sjf8l3a";
-    };
-  };
-in
-
-with versionMap.${version};
-
-stdenv.mkDerivation  {
-  name = "fluidsynth-${fluidsynthVersion}";
-  version = fluidsynthVersion;
-
-  src = fetchFromGitHub {
-    owner = "FluidSynth";
-    repo = "fluidsynth";
-    rev = "v${fluidsynthVersion}";
-    inherit sha256;
-  };
 
-  nativeBuildInputs = [ pkg-config cmake ];
-
-  buildInputs = [ glib libsndfile libpulseaudio libjack2 ]
-    ++ lib.optionals stdenv.isLinux [ alsaLib ]
-    ++ lib.optionals stdenv.isDarwin [ AudioUnit CoreAudio CoreMIDI CoreServices ];
-
-  cmakeFlags = [ "-Denable-framework=off" ];
-
-  meta = with lib; {
-    description = "Real-time software synthesizer based on the SoundFont 2 specifications";
-    homepage    = "https://www.fluidsynth.org";
-    license     = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ goibhniu lovek323 ];
-    platforms   = platforms.unix;
-  };
+in
+rec {
+  fluidsynth_1 = generic "1.1.11" "sha256-sK1OUBwEzIcYIFiq74iG+hwW3/hdqSmrg4bg1weW5Vg=";
+  fluidsynth_2 = generic "2.2.0" "sha256-FT+GhiX5fcTLd8Pk9haaaEoP3aoXNf+V82lDwSdWyZw=";
+  fluidsynth = fluidsynth_2;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d6636416eeb..d503f6c03e4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22876,10 +22876,12 @@ in
 
   flwrap = callPackage ../applications/radio/flwrap { };
 
-  fluidsynth = callPackage ../applications/audio/fluidsynth {
+  inherit (callPackages ../applications/audio/fluidsynth {
      inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio CoreMIDI CoreServices;
-  };
-  fluidsynth_1 = fluidsynth.override { version = "1"; };
+   })
+   fluidsynth_1
+   fluidsynth_2
+   fluidsynth;
 
   fmit = libsForQt5.callPackage ../applications/audio/fmit { };
 
