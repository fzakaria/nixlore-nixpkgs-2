From: "Zeyi Fan" <zeyi@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wezterm: build as macOS app
Date: Thu, 07 Jan 2021 02:50:49 +0000
Message-ID: <108632.patch.b9f0b2885b19@nixpkgs.nixlore.dev>
In-Reply-To: <108632@nixpkgs.nixlore.dev>
References: <108632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108632/commits/b9f0b2885b1986b12a1fe1e527b12d5c58e936dd
X-GitHub-Login: fanzeyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix    | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 8f0c6777e375..a30afa1ce68a 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -30,12 +30,11 @@
 , zlib
 }:
 let
-  commonRuntimeDeps = [
+  runtimeDeps = [
     zlib
     fontconfig
     freetype
-  ];
-  linuxRuntimeDeps = [
+  ] ++ stdenv.lib.optionals (stdenv.isLinux) [
     libX11
     xcbutil
     libxcb
@@ -48,10 +47,11 @@ let
     wayland
     libGLU
     libGL
+  ] ++ stdenv.lib.optionals (stdenv.isDarwin) [
+    Foundation
+    CoreGraphics
+    Cocoa
   ];
-  runtimeDeps = commonRuntimeDeps
-    ++ stdenv.lib.optionals (!stdenv.isDarwin) linuxRuntimeDeps
-    ++ stdenv.lib.optionals (stdenv.isDarwin) [ Foundation CoreGraphics Cocoa ];
   pname = "wezterm";
 in
 
@@ -78,12 +78,21 @@ rustPlatform.buildRustPackage {
   buildInputs = runtimeDeps;
 
   installPhase = ''
-    for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
   '' + stdenv.lib.optionalString stdenv.isLinux ''
+    for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
       patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
-  '' + ''
       install -D $releaseDir/$artifact -t $out/bin
     done
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+  mkdir -p "$out/Applications"
+  OUT_APP="$out/Applications/WezTerm.app"
+  cp -r assets/macos/WezTerm.app "$OUT_APP"
+  rm $OUT_APP/*.dylib
+  cp -r assets/shell-integration/* "$OUT_APP"
+  cp $releaseDir/wezterm "$OUT_APP"
+  cp $releaseDir/wezterm-mux-server "$OUT_APP"
+  cp $releaseDir/wezterm-gui "$OUT_APP"
+  cp $releaseDir/strip-ansi-escapes "$OUT_APP"
   '';
 
   # prevent further changes to the RPATH
