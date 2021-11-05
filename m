From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] bespokesynth: use cmakeBuildType
Date: Fri, 05 Nov 2021 07:33:29 +0000
Message-ID: <144708.patch.3cdaf764d822@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/3cdaf764d8224344b5fe6d442850cd6c61db8536
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index 552882897025..1b8ca301df0b 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -5,7 +5,6 @@
 , libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
 , gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf
 , Cocoa, WebKit, CoreServices, CoreAudioKit
-, buildType ? "Release" # "Debug", or "Release"
 # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
 # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
 # Read more in https://github.com/NixOS/nixpkgs/issues/145607
@@ -39,9 +38,9 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=${buildType}"
-  ] ++ lib.optional enableVST2 "-DBESPOKE_VST2_SDK_LOCATION=${vst-sdk}/VST2_SDK";
+  cmakeBuildType = "Release";
+
+  cmakeFlags = lib.optionals enableVST2 [ "-DBESPOKE_VST2_SDK_LOCATION=${vst-sdk}/VST2_SDK" ];
 
   nativeBuildInputs = [ python3 makeWrapper cmake pkg-config ninja ];
 
@@ -84,7 +83,7 @@ stdenv.mkDerivation rec {
 
   postInstall = if stdenv.hostPlatform.isDarwin then ''
     mkdir -p $out/{Applications,bin}
-    mv Source/BespokeSynth_artefacts/${buildType}/BespokeSynth.app $out/Applications/
+    mv Source/BespokeSynth_artefacts/${cmakeBuildType}/BespokeSynth.app $out/Applications/
     # Symlinking confuses the resource finding about the actual location of the binary
     # Resources are looked up relative to the executed file's location
     makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
