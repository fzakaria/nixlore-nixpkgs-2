From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! MoniqueMonosynth: init at 2022-05-02
Date: Thu, 26 May 2022 21:08:53 +0000
Message-ID: <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
In-Reply-To: <174801@nixpkgs.nixlore.dev>
References: <174801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174801/commits/67498d470f62adbc697592fc4374b20d4a888a68
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/MoniqueMonosynth/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/MoniqueMonosynth/default.nix b/pkgs/applications/audio/MoniqueMonosynth/default.nix
index c92290968be9..1c3bbbc8e55d 100644
--- a/pkgs/applications/audio/MoniqueMonosynth/default.nix
+++ b/pkgs/applications/audio/MoniqueMonosynth/default.nix
@@ -2,6 +2,7 @@
 , lib
 , fetchFromGitHub
 , cmake
+, ninja
 , pkg-config
 , alsa-lib
 , curl
@@ -39,7 +40,7 @@ stdenv.mkDerivation {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ cmake ninja pkg-config ];
 
   buildInputs = [
     alsa-lib
@@ -67,18 +68,16 @@ stdenv.mkDerivation {
   patches = [ ./no-lto-no-werror.patch ];
 
   # JUCE dlopen's these at runtime, crashes without them
-  NIX_LDFLAGS = (toString [
+  NIX_LDFLAGS = [
     "-lX11"
     "-lXext"
     "-lXcursor"
     "-lXinerama"
     "-lXrandr"
-  ]);
+  ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/lib/vst3
-    mkdir -p $out/lib/lv2
+    mkdir -p $out/bin $out/lib/vst3 $out/lib/lv2
 
     cp -r MoniqueMonosynth_artefacts/Release/LV2/MoniqueMonosynth.lv2 $out/lib/lv2
     cp -r MoniqueMonosynth_artefacts/Release/VST3/MoniqueMonosynth.vst3 $out/lib/vst3
@@ -89,7 +88,6 @@ stdenv.mkDerivation {
     description = "A monophonic synth from Thomas Arndt";
     homepage = "https://github.com/surge-synthesizer/monique-monosynth";
     license = with licenses; [ gpl3Only mit ];
-    # Assumed to be the same as for Surge-XT
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ minijackson ];
   };
