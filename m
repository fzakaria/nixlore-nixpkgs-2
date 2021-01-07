From: "Zeyi Fan" <zeyi@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wezterm: add macOS support
Date: Thu, 07 Jan 2021 02:50:48 +0000
Message-ID: <108632.patch.ab64e82e3262@nixpkgs.nixlore.dev>
In-Reply-To: <108632@nixpkgs.nixlore.dev>
References: <108632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108632/commits/ab64e82e32626f6c8d484a123428f8d5f7e65fee
X-GitHub-Login: fanzeyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix    | 23 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 35b2500c7c97..8f0c6777e375 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -1,4 +1,5 @@
-{ rustPlatform
+{ stdenv
+, rustPlatform
 , lib
 , fetchFromGitHub
 
@@ -8,6 +9,11 @@
 , openssl
 , perl
 
+# Apple frameworks
+, CoreGraphics
+, Cocoa
+, Foundation
+
 , dbus
 , libX11
 , xcbutil
@@ -24,7 +30,12 @@
 , zlib
 }:
 let
-  runtimeDeps = [
+  commonRuntimeDeps = [
+    zlib
+    fontconfig
+    freetype
+  ];
+  linuxRuntimeDeps = [
     libX11
     xcbutil
     libxcb
@@ -33,14 +44,14 @@ let
     libxkbcommon
     dbus
     libglvnd
-    zlib
     egl-wayland
     wayland
     libGLU
     libGL
-    fontconfig
-    freetype
   ];
+  runtimeDeps = commonRuntimeDeps
+    ++ stdenv.lib.optionals (!stdenv.isDarwin) linuxRuntimeDeps
+    ++ stdenv.lib.optionals (stdenv.isDarwin) [ Foundation CoreGraphics Cocoa ];
   pname = "wezterm";
 in
 
@@ -68,7 +79,9 @@ rustPlatform.buildRustPackage {
 
   installPhase = ''
     for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
+  '' + stdenv.lib.optionalString stdenv.isLinux ''
       patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
+  '' + ''
       install -D $releaseDir/$artifact -t $out/bin
     done
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f008ac7b1026..eef014864f28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -811,7 +811,9 @@ in
 
   wayst = callPackage ../applications/terminal-emulators/wayst { };
 
-  wezterm = callPackage ../applications/terminal-emulators/wezterm { };
+  wezterm = callPackage ../applications/terminal-emulators/wezterm {
+    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation;
+  };
 
   x3270 = callPackage ../applications/terminal-emulators/x3270 { };
 
