From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] bespokesynth: fix darwin support
Date: Fri, 05 Nov 2021 07:33:28 +0000
Message-ID: <144708.patch.07ed9542fe4e@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/07ed9542fe4ef50a9dcd7d25c4fb8c37059e8444
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bespokesynth/default.nix            | 29 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  6 ++--
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index cf1e938fe8a6..552882897025 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -4,6 +4,7 @@
 , libX11, libXrandr, libXinerama, libXext, libXcursor, libGL
 , libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
 , gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf
+, Cocoa, WebKit, CoreServices, CoreAudioKit
 , buildType ? "Release" # "Debug", or "Release"
 # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
 # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
@@ -44,8 +45,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ python3 makeWrapper cmake pkg-config ninja ];
 
-  # List obtained in https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # List obtained in https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
     libX11
     libXrandr
     libXinerama
@@ -69,12 +70,28 @@ stdenv.mkDerivation rec {
     pcre
     mount
     patchelf
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Cocoa
+    WebKit
+    CoreServices
+    CoreAudioKit
   ];
 
-  # Ensure zenity is available, or it won't be able to open new files.
-  # Ensure the python used for compilation is the same as the python used at run-time.
-  # jedi is also required for auto-completion.
-  postInstall = ''
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
+    # Fails to find fp.h on its own
+    "-isystem ${CoreServices}/Library/Frameworks/CoreServices.framework/Versions/Current/Frameworks/CarbonCore.framework/Versions/Current/Headers/"
+  ]);
+
+  postInstall = if stdenv.hostPlatform.isDarwin then ''
+    mkdir -p $out/{Applications,bin}
+    mv Source/BespokeSynth_artefacts/${buildType}/BespokeSynth.app $out/Applications/
+    # Symlinking confuses the resource finding about the actual location of the binary
+    # Resources are looked up relative to the executed file's location
+    makeWrapper $out/{Applications/BespokeSynth.app/Contents/MacOS,bin}/BespokeSynth
+  '' else ''
+    # Ensure zenity is available, or it won't be able to open new files.
+    # Ensure the python used for compilation is the same as the python used at run-time.
+    # jedi is also required for auto-completion.
     wrapProgram $out/bin/BespokeSynth --prefix PATH : '${
       lib.makeBinPath [
         gnome.zenity
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db457e02cf36..8fa121ac4800 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24013,9 +24013,11 @@ with pkgs;
 
   berry = callPackage ../applications/window-managers/berry { };
 
-  bespokesynth = callPackage ../applications/audio/bespokesynth { };
+  bespokesynth = callPackage ../applications/audio/bespokesynth {
+    inherit (darwin.apple_sdk.frameworks) Cocoa WebKit CoreServices CoreAudioKit;
+  };
 
-  bespokesynth-with-vst2 = callPackage ../applications/audio/bespokesynth {
+  bespokesynth-with-vst2 = bespokesynth.override {
     enableVST2 = true;
   };
 
