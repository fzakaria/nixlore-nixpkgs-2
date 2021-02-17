From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bambootracker: 0.4.5 -> 0.4.6
Date: Wed, 17 Feb 2021 17:01:19 +0000
Message-ID: <113415.patch.2da6f55e58ad@nixpkgs.nixlore.dev>
In-Reply-To: <113415@nixpkgs.nixlore.dev>
References: <113415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113415/commits/2da6f55e58ade2d1f45f153ac243d5c959b36ae6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a6928132ba69071ca8497fbb5f3d4806714cac9)

Modified to work without refactored RtAudio/RtMidi packages.
---
 .../audio/bambootracker/default.nix           | 43 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  5 ++-
 2 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
index f1f97de256e6..18a98eaaeb64 100644
--- a/pkgs/applications/audio/bambootracker/default.nix
+++ b/pkgs/applications/audio/bambootracker/default.nix
@@ -1,48 +1,59 @@
 { mkDerivation
 , stdenv
+, lib
 , fetchFromGitHub
 , qmake
-, qtbase
+, pkg-config
 , qttools
+, qtbase
 , alsaSupport ? stdenv.hostPlatform.isLinux
 , alsaLib
 , pulseSupport ? stdenv.hostPlatform.isLinux
 , libpulseaudio
 , jackSupport ? stdenv.hostPlatform.isUnix
-, libjack2
+, jack
+, CoreAudio
+, CoreMIDI
+, CoreFoundation
+, CoreServices
 }:
 let
-
-  inherit (stdenv.lib) optional optionals;
-
+  inherit (lib) optional optionals;
 in
 mkDerivation rec {
   pname = "bambootracker";
-  version = "0.4.5";
+  version = "0.4.6";
 
   src = fetchFromGitHub {
     owner = "rerrahkr";
     repo = "BambooTracker";
     rev = "v${version}";
-    sha256 = "0ibi0sykxf6cp5la2c4pgxf5gvy56yv259fbmdwdrdyv6vlddf42";
+    sha256 = "1qn4ax9cmmr1slkn83575m9a4wan3r4r6k7cnf4yq2nmh2znpjnh";
+    fetchSubmodules = true;
   };
 
-  sourceRoot = "source/BambooTracker";
-
-  nativeBuildInputs = [ qmake qttools ];
+  nativeBuildInputs = [ qmake qttools pkg-config ];
 
   buildInputs = [ qtbase ]
     ++ optional alsaSupport alsaLib
     ++ optional pulseSupport libpulseaudio
-    ++ optional jackSupport libjack2;
+    ++ optional jackSupport jack
+    ++ optionals stdenv.hostPlatform.isDarwin [
+    CoreAudio
+    CoreMIDI
+    CoreFoundation
+    CoreServices
+  ];
+
+  qmakeFlags = optionals alsaSupport [ "CONFIG+=use_alsa" ]
+    ++ optionals pulseSupport [ "CONFIG+=use_pulse" ]
+    ++ optionals jackSupport [ "CONFIG+=use_jack" ];
 
-  qmakeFlags = [ "CONFIG+=release" "CONFIG-=debug" ]
-    ++ optional pulseSupport "CONFIG+=use_pulse"
-    ++ optionals jackSupport [ "CONFIG+=use_jack" "CONFIG+=jack_has_rename" ];
+  postConfigure = "make qmake_all";
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A tracker for YM2608 (OPNA) which was used in NEC PC-8801/9801 series computers";
-    homepage = "https://github.com/rerrahkr/BambooTracker";
+    homepage = "https://rerrahkr.github.io/BambooTracker";
     license = licenses.gpl2Only;
     platforms = platforms.all;
     maintainers = with maintainers; [ OPNA2608 ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e9479992bb8..5a49cf2c898e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19631,7 +19631,10 @@ in
 
   azpainter = callPackage ../applications/graphics/azpainter { };
 
-  bambootracker = libsForQt5.callPackage ../applications/audio/bambootracker { };
+  bambootracker = libsForQt5.callPackage ../applications/audio/bambootracker {
+    jack = libjack2;
+    inherit (darwin.apple_sdk.frameworks) CoreAudio CoreMIDI CoreFoundation CoreServices;
+  };
 
   cadence = let
     # Use Qt 5.14 consistently
