From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: remove `inherit (darwin)` references on all-packages.nix
Date: Tue, 27 Dec 2022 02:05:21 +0000
Message-ID: <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
In-Reply-To: <207899@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899/commits/54b62afa7d4097be95e2a5637bf068938f56aeee
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/adlplug/default.nix   |  44 +++----
 pkgs/applications/audio/audacity/default.nix  |   7 +-
 .../emulators/dolphin-emu/master.nix          |  11 +-
 .../emulators/dolphin-emu/primehack.nix       |   8 +-
 .../emulators/mednafen/default.nix            |   5 +-
 pkgs/applications/misc/binocle/default.nix    |  31 +++--
 pkgs/applications/misc/cloak/default.nix      |  10 +-
 .../terminal-emulators/alacritty/default.nix  |  36 +++---
 .../terminal-emulators/kitty/default.nix      |  54 ++++++---
 .../terminal-emulators/mlterm/default.nix     |  23 +++-
 .../terminal-emulators/tilda/default.nix      |   7 +-
 .../terminal-emulators/wezterm/default.nix    |  34 +++---
 .../libraries/gstreamer/default.nix           |  16 ++-
 pkgs/development/misc/brev-cli/default.nix    |   5 +-
 pkgs/development/tools/castxml/default.nix    |   9 +-
 pkgs/development/tools/cocogitto/default.nix  |  15 ++-
 .../tools/misc/slint-lsp/default.nix          |  17 +--
 .../tools/rust/probe-rs-cli/default.nix       |  12 +-
 .../tools/rust/probe-run/default.nix          |  20 ++--
 pkgs/servers/bindle/default.nix               |  14 ++-
 pkgs/servers/binserve/default.nix             |  10 +-
 pkgs/servers/http/dufs/default.nix            |  12 +-
 pkgs/tools/admin/coldsnap/default.nix         |   7 +-
 pkgs/tools/misc/atuin/default.nix             |   6 +-
 pkgs/tools/misc/silicon/default.nix           |  17 +--
 pkgs/tools/networking/edgedb/default.nix      |  22 ++--
 pkgs/tools/security/arti/default.nix          |   5 +-
 pkgs/tools/security/keybase/default.nix       |  23 +++-
 pkgs/top-level/all-packages.nix               | 113 ++++--------------
 29 files changed, 338 insertions(+), 255 deletions(-)

diff --git a/pkgs/applications/audio/adlplug/default.nix b/pkgs/applications/audio/adlplug/default.nix
index a0f5b48a6323..3df05488c84f 100644
--- a/pkgs/applications/audio/adlplug/default.nix
+++ b/pkgs/applications/audio/adlplug/default.nix
@@ -13,29 +13,33 @@
 , libXinerama
 , libXext
 , libXcursor
-, Foundation
-, Cocoa
-, Carbon
-, CoreServices
-, ApplicationServices
-, CoreAudio
-, CoreMIDI
-, AudioToolbox
-, Accelerate
-, CoreImage
-, IOKit
-, AudioUnit
-, QuartzCore
-, WebKit
-, DiscRecording
-, CoreAudioKit
-
-  # Enabling JACK requires a JACK server at runtime, no fallback mechanism
-, withJack ? false, jack
-
+# Enabling JACK requires a JACK server at runtime, no fallback mechanism
+, withJack ? false, libjack2
 , type ? "ADL"
+, darwin
 }:
 
+let
+  jack = libjack2;
+  inherit (darwin.apple_sdk.frameworks)
+    Accelerate
+    ApplicationServices
+    AudioToolbox
+    AudioUnit
+    Carbon
+    Cocoa
+    CoreAudio
+    CoreAudioKit
+    CoreImage
+    CoreMIDI
+    CoreServices
+    DiscRecording
+    Foundation
+    IOKit
+    QuartzCore
+    WebKit
+  ;
+in
 assert lib.assertOneOf "type" type [ "ADL" "OPN" ];
 let
   chip = {
diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
index 44ba848bc2b7..a17f984d807f 100644
--- a/pkgs/applications/audio/audacity/default.nix
+++ b/pkgs/applications/audio/audacity/default.nix
@@ -52,13 +52,16 @@
 , gtk3
 , libpng
 , libjpeg
-, AppKit
-, CoreAudioKit
+, darwin
 }:
 
 # TODO
 # 1. detach sbsms
 
+let
+  inherit (lib) optionals;
+  inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudioKit;
+in
 stdenv.mkDerivation rec {
   pname = "audacity";
   version = "3.2.3";
diff --git a/pkgs/applications/emulators/dolphin-emu/master.nix b/pkgs/applications/emulators/dolphin-emu/master.nix
index 17a3049ea4f0..44cf1e7dc58e 100644
--- a/pkgs/applications/emulators/dolphin-emu/master.nix
+++ b/pkgs/applications/emulators/dolphin-emu/master.nix
@@ -41,15 +41,14 @@
 , jq
 
   # Darwin-only dependencies
-, CoreBluetooth
-, ForceFeedback
-, IOKit
-, VideoToolbox
-, OpenGL
 , libpng
-, moltenvk
+, darwin
 }:
 
+let
+    inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL VideoToolbox;
+    inherit (darwin) moltenvk;
+in
 stdenv.mkDerivation rec {
   pname = "dolphin-emu";
   version = "5.0-17269";
diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
index 73a4485af260..b0bc8573e06a 100644
--- a/pkgs/applications/emulators/dolphin-emu/primehack.nix
+++ b/pkgs/applications/emulators/dolphin-emu/primehack.nix
@@ -38,14 +38,14 @@
 , libpulseaudio
 
 # - Inputs used for Darwin
-, CoreBluetooth
-, ForceFeedback
-, IOKit
-, OpenGL
 , libpng
 , hidapi
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
+in
 stdenv.mkDerivation rec {
   pname = "dolphin-emu-primehack";
   version = "1.0.6a";
diff --git a/pkgs/applications/emulators/mednafen/default.nix b/pkgs/applications/emulators/mednafen/default.nix
index bcc58ccb76a0..c8d5a0e4faa8 100644
--- a/pkgs/applications/emulators/mednafen/default.nix
+++ b/pkgs/applications/emulators/mednafen/default.nix
@@ -15,9 +15,12 @@
 , libsndfile
 , pkg-config
 , zlib
-, libiconv
+, darwin
 }:
 
+let
+  inherit (darwin) libiconv;
+in
 stdenv.mkDerivation rec {
   pname = "mednafen";
   version = "1.29.0";
diff --git a/pkgs/applications/misc/binocle/default.nix b/pkgs/applications/misc/binocle/default.nix
index 6a999790635a..71765ab771dc 100644
--- a/pkgs/applications/misc/binocle/default.nix
+++ b/pkgs/applications/misc/binocle/default.nix
@@ -3,17 +3,16 @@
 , rustPlatform
 , fetchFromGitHub
 , makeWrapper
-, AppKit
-, CoreFoundation
-, CoreGraphics
-, CoreVideo
-, Foundation
-, Metal
-, QuartzCore
-, xorg
 , vulkan-loader
+, darwin
+, xorg
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks)
+    AppKit CoreFoundation CoreGraphics CoreVideo Foundation Metal QuartzCore;
+  inherit (xorg) libX11 libXcursor libXi libXrandr;
+in
 rustPlatform.buildRustPackage rec {
   pname = "binocle";
   version = "0.3.0";
@@ -32,12 +31,24 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin [
-    AppKit CoreFoundation CoreGraphics CoreVideo Foundation Metal QuartzCore
+    AppKit
+    CoreFoundation
+    CoreGraphics
+    CoreVideo
+    Foundation
+    Metal
+    QuartzCore
   ];
 
   postInstall = lib.optionalString (!stdenv.isDarwin) ''
     wrapProgram $out/bin/binocle \
-      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath (with xorg; [ libX11 libXcursor libXi libXrandr ] ++ [ vulkan-loader ])}
+      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([
+        libX11
+        libXcursor
+        libXi
+        libXrandr
+        vulkan-loader
+      ])}
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/cloak/default.nix b/pkgs/applications/misc/cloak/default.nix
index 7c362961b4be..17aaafe7ac4c 100644
--- a/pkgs/applications/misc/cloak/default.nix
+++ b/pkgs/applications/misc/cloak/default.nix
@@ -1,5 +1,13 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
+{ lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin,
+}:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "cloak";
   version = "0.3.0";
diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
index 7c0bd8b6410a..f019086e1b50 100644
--- a/pkgs/applications/terminal-emulators/alacritty/default.nix
+++ b/pkgs/applications/terminal-emulators/alacritty/default.nix
@@ -1,36 +1,29 @@
-{ stdenv
-, lib
+{ lib
+, stdenv
 , fetchFromGitHub
 , fetchpatch
-, rustPlatform
-, nixosTests
-
 , cmake
-, installShellFiles
-, makeWrapper
-, ncurses
-, pkg-config
-, python3
-
 , expat
 , fontconfig
 , freetype
+, installShellFiles
 , libGL
-, xorg
+, libiconv
 , libxkbcommon
+, makeWrapper
+, ncurses
+, nixosTests
+, pkg-config
+, python3
+, rustPlatform
 , wayland
 , xdg-utils
-
-  # Darwin Frameworks
-, AppKit
-, CoreGraphics
-, CoreServices
-, CoreText
-, Foundation
-, libiconv
-, OpenGL
+, xorg
+, darwin
 }:
 let
+  inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
+
   rpathLibs = [
     expat
     fontconfig
@@ -46,6 +39,7 @@ let
     libxkbcommon
     wayland
   ];
+
 in
 rustPlatform.buildRustPackage rec {
   pname = "alacritty";
diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index b6a6ca7780fb..b6ed1ecb212e 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -1,31 +1,47 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages, libunistring
-, harfbuzz, fontconfig, pkg-config, ncurses, imagemagick
-, libstartup_notification, libGL, libX11, libXrandr, libXinerama, libXcursor
-, libxkbcommon, libXi, libXext, wayland-protocols, wayland
-, lcms2
-, librsync
-, openssl
-, installShellFiles
+{ lib
+, stdenv
+, fetchFromGitHub
+, bashInteractive
 , dbus
-, darwin
-, Cocoa
-, CoreGraphics
-, Foundation
-, IOKit
-, Kernel
-, OpenGL
+, fish
+, fontconfig
+, harfbuzz
+, imagemagick
+, installShellFiles
+, lcms2
+, libGL
+, libX11
+, libXcursor
+, libXext
+, libXi
+, libXinerama
+, libXrandr
 , libcanberra
 , libicns
 , libpng
+, librsync
+, libstartup_notification
+, libunistring
+, libxkbcommon
+, ncurses
+, nixosTests
+, openssl
+, pkg-config
 , python3
+, python3Packages
+, wayland
+, wayland-protocols
 , zlib
-, bashInteractive
 , zsh
-, fish
-, nixosTests
+
+, darwin
 }:
 
 with python3Packages;
+let
+  inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
+  harfbuzz_custom = harfbuzz.override { withCoreText = stdenv.isDarwin; };
+in
 buildPythonApplication rec {
   pname = "kitty";
   version = "0.26.2";
@@ -39,7 +55,7 @@ buildPythonApplication rec {
   };
 
   buildInputs = [
-    harfbuzz
+    harfbuzz_custom
     ncurses
     lcms2
     librsync
diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 2783795f3e53..4fb1459665d8 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -1,13 +1,28 @@
-{ stdenv, lib, fetchFromGitHub, pkg-config, autoconf, makeDesktopItem, nixosTests
-, libX11, gdk-pixbuf, cairo, libXft, gtk3, vte
+{ stdenv
+, lib
+, fetchFromGitHub
+, autoconf
+, cairo
+, gdk-pixbuf
+, gtk3
+, libX11
+, libXft
+, makeDesktopItem
+, nixosTests
+, pkg-config
+, vte
+
 , harfbuzz #substituting glyphs with opentype fonts
 , fribidi, m17n_lib #bidi and encoding
 , openssl, libssh2 #build-in ssh
 , fcitx, ibus, uim #IME
 , wrapGAppsHook #color picker in mlconfig
-, Cocoa #Darwin
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk_11_0.frameworks) Cocoa;
+in
 stdenv.mkDerivation rec {
   pname = "mlterm";
   version = "3.9.2";
@@ -119,7 +134,7 @@ stdenv.mkDerivation rec {
     homepage = "http://mlterm.sourceforge.net/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ vrthra ramkromberg atemu ];
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; unix;
     broken = stdenv.system == "aarch64-darwin"; # https://github.com/arakiken/mlterm/issues/51
   };
 }
diff --git a/pkgs/applications/terminal-emulators/tilda/default.nix b/pkgs/applications/terminal-emulators/tilda/default.nix
index 01cc4f527a91..32c8f598b516 100644
--- a/pkgs/applications/terminal-emulators/tilda/default.nix
+++ b/pkgs/applications/terminal-emulators/tilda/default.nix
@@ -1,10 +1,11 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , autoreconfHook
 , pkg-config
 , expat
 , gettext
-, gtk
+, gtk3
 , libconfuse
 , pcre2
 , vte
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config ];
   buildInputs = [
     gettext
-    gtk
+    gtk3
     libconfuse
     pcre2
     vte
diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index cece7cb8a01e..d003d03e2939 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -1,33 +1,33 @@
-{ stdenv
-, rustPlatform
-, lib
+{ lib
+, stdenv
 , fetchFromGitHub
-, ncurses
-, perl
-, pkg-config
-, python3
 , fontconfig
 , installShellFiles
-, openssl
 , libGL
 , libX11
+, libiconv
 , libxcb
 , libxkbcommon
+, ncurses
+, nixosTests
+, openssl
+, perl
+, pkg-config
+, python3
+, runCommand
+, rustPlatform
+, wayland
 , xcbutil
 , xcbutilimage
 , xcbutilkeysyms
 , xcbutilwm
-, wayland
 , zlib
-, CoreGraphics
-, Cocoa
-, Foundation
-, libiconv
-, UserNotifications
-, nixosTests
-, runCommand
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk_11_0.frameworks) Cocoa CoreGraphics Foundation UserNotifications;
+in
 rustPlatform.buildRustPackage rec {
   pname = "wezterm";
   version = "20221119-145034-49b9839f";
@@ -81,8 +81,8 @@ rustPlatform.buildRustPackage rec {
     Cocoa
     CoreGraphics
     Foundation
-    libiconv
     UserNotifications
+    libiconv
   ];
 
   buildFeatures = [ "distro-defaults" ];
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 9b67dd49c82b..0016048b931b 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -1,5 +1,12 @@
-{ callPackage, AudioToolbox, AVFoundation, Cocoa, CoreFoundation, CoreMedia, CoreServices, CoreVideo, DiskArbitration, Foundation, IOKit, MediaToolbox, OpenGL, VideoToolbox }:
-
+{ callPackage,
+  darwin,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks)
+    AudioToolbox AVFoundation Cocoa CoreFoundation CoreMedia CoreServices
+    CoreVideo DiskArbitration Foundation IOKit MediaToolbox OpenGL VideoToolbox;
+in
 {
   gstreamer = callPackage ./core { inherit CoreServices; };
 
@@ -9,7 +16,10 @@
 
   gst-plugins-good = callPackage ./good { inherit Cocoa; };
 
-  gst-plugins-bad = callPackage ./bad { inherit AudioToolbox AVFoundation CoreMedia CoreVideo Foundation MediaToolbox VideoToolbox; };
+  gst-plugins-bad = callPackage ./bad {
+    inherit AudioToolbox AVFoundation CoreMedia CoreVideo Foundation MediaToolbox
+      VideoToolbox;
+  };
 
   gst-plugins-ugly = callPackage ./ugly { inherit CoreFoundation DiskArbitration IOKit; };
 
diff --git a/pkgs/development/misc/brev-cli/default.nix b/pkgs/development/misc/brev-cli/default.nix
index d25bb93d49f4..5c57c8c309b5 100644
--- a/pkgs/development/misc/brev-cli/default.nix
+++ b/pkgs/development/misc/brev-cli/default.nix
@@ -1,8 +1,11 @@
 { lib
-, buildGoModule
+, buildGo118Module
 , fetchFromGitHub
 }:
 
+let
+  buildGoModule = buildGo118Module; # build fails with 1.19
+in
 buildGoModule rec {
   pname = "brev-cli";
   version = "0.6.197";
diff --git a/pkgs/development/tools/castxml/default.nix b/pkgs/development/tools/castxml/default.nix
index d26ef76bb8cb..43ce281acb23 100644
--- a/pkgs/development/tools/castxml/default.nix
+++ b/pkgs/development/tools/castxml/default.nix
@@ -2,16 +2,19 @@
 , stdenv
 , fetchFromGitHub
 , cmake
-, libclang
 , libffi
 , libxml2
-, llvm
-, sphinx
 , zlib
+, llvmPackages
+, python3
 , withManual ? true
 , withHTML ? true
 }:
 
+let
+  inherit (llvmPackages) libclang llvm;
+  inherit (python3.pkgs) sphinx;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "castxml";
   version = "0.5.1";
diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
index 52fdf0c1e400..0c6e5decef5a 100644
--- a/pkgs/development/tools/cocogitto/default.nix
+++ b/pkgs/development/tools/cocogitto/default.nix
@@ -1,5 +1,16 @@
-{ lib, rustPlatform, fetchFromGitHub, installShellFiles, stdenv, Security, makeWrapper, libgit2 }:
-
+{ lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin,
+  installShellFiles,
+  libgit2,
+  makeWrapper,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "cocogitto";
   version = "5.2.0";
diff --git a/pkgs/development/tools/misc/slint-lsp/default.nix b/pkgs/development/tools/misc/slint-lsp/default.nix
index 23fc5cc25e37..f64f0d3bded7 100644
--- a/pkgs/development/tools/misc/slint-lsp/default.nix
+++ b/pkgs/development/tools/misc/slint-lsp/default.nix
@@ -1,25 +1,20 @@
 { lib
 , stdenv
-, rustPlatform
 , fetchCrate
-, pkg-config
 , cmake
 , fontconfig
 , libGL
-, xorg
+, libiconv
 , libxkbcommon
+, pkg-config
+, rustPlatform
 , wayland
-  # Darwin Frameworks
-, AppKit
-, CoreGraphics
-, CoreServices
-, CoreText
-, Foundation
-, libiconv
-, OpenGL
+, xorg
+, darwin
 }:
 
 let
+  inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
   rpathLibs = [ fontconfig libGL xorg.libxcb xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi ]
     ++ lib.optionals stdenv.isLinux [ libxkbcommon wayland ];
 in
diff --git a/pkgs/development/tools/rust/probe-rs-cli/default.nix b/pkgs/development/tools/rust/probe-rs-cli/default.nix
index 0cce6354fb99..4478c087b6b7 100644
--- a/pkgs/development/tools/rust/probe-rs-cli/default.nix
+++ b/pkgs/development/tools/rust/probe-rs-cli/default.nix
@@ -1,5 +1,15 @@
-{ lib, stdenv, rustPlatform, fetchCrate, pkg-config, libusb1, AppKit }:
+{ lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  libusb1,
+  darwin,
+}:
 
+let
+  inherit (darwin.apple_sdk.frameworks) AppKit;
+in
 rustPlatform.buildRustPackage rec {
   pname = "probe-rs-cli";
   version = "0.13.0";
diff --git a/pkgs/development/tools/rust/probe-run/default.nix b/pkgs/development/tools/rust/probe-run/default.nix
index 59d9f7c6d595..209b1174e83e 100644
--- a/pkgs/development/tools/rust/probe-run/default.nix
+++ b/pkgs/development/tools/rust/probe-run/default.nix
@@ -1,14 +1,16 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchCrate
-, pkg-config
-, libusb1
-, libiconv
-, AppKit
-, IOKit
+{ lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  libiconv,
+  libusb1,
+  pkg-config,
+  darwin,
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) AppKit IOKit;
+in
 rustPlatform.buildRustPackage rec {
   pname = "probe-run";
   version = "0.3.5";
diff --git a/pkgs/servers/bindle/default.nix b/pkgs/servers/bindle/default.nix
index e698dc1a4b69..b3353adda750 100644
--- a/pkgs/servers/bindle/default.nix
+++ b/pkgs/servers/bindle/default.nix
@@ -1,5 +1,15 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, Security, pkg-config, openssl }:
-
+{ lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  openssl,
+  darwin,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "bindle";
   version = "0.8.1";
diff --git a/pkgs/servers/binserve/default.nix b/pkgs/servers/binserve/default.nix
index 23ebe0c270f8..4afdb55efd20 100644
--- a/pkgs/servers/binserve/default.nix
+++ b/pkgs/servers/binserve/default.nix
@@ -1,5 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices }:
+{ lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+}:
 
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices;
+in
 rustPlatform.buildRustPackage rec {
   pname = "binserve";
   version = "0.2.0";
diff --git a/pkgs/servers/http/dufs/default.nix b/pkgs/servers/http/dufs/default.nix
index af02b7199610..564287945d27 100644
--- a/pkgs/servers/http/dufs/default.nix
+++ b/pkgs/servers/http/dufs/default.nix
@@ -1,5 +1,15 @@
-{ stdenv, lib, fetchFromGitHub, rustPlatform, Security, openssl, pkg-config }:
+{ lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+  darwin,
+}:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "dufs";
   version = "0.31.0";
diff --git a/pkgs/tools/admin/coldsnap/default.nix b/pkgs/tools/admin/coldsnap/default.nix
index 3717550846c2..79a910f372ab 100644
--- a/pkgs/tools/admin/coldsnap/default.nix
+++ b/pkgs/tools/admin/coldsnap/default.nix
@@ -1,12 +1,15 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , openssl
-, stdenv
-, Security
 , pkg-config
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "coldsnap";
   version = "0.4.2";
diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
index 9d3de4aaa5f9..087b9e1d0c9e 100644
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -4,11 +4,13 @@
 , installShellFiles
 , rustPlatform
 , libiconv
-, Security
-, SystemConfiguration
+, darwin
 , nixosTests
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+in
 rustPlatform.buildRustPackage rec {
   pname = "atuin";
   version = "12.0.0";
diff --git a/pkgs/tools/misc/silicon/default.nix b/pkgs/tools/misc/silicon/default.nix
index e894827ac337..c6b5aca2792a 100644
--- a/pkgs/tools/misc/silicon/default.nix
+++ b/pkgs/tools/misc/silicon/default.nix
@@ -4,20 +4,21 @@
 , fetchFromGitHub
 , pkg-config
 , cmake
-, llvmPackages
 , expat
-, freetype
-, libxcb
-, python3
-, libiconv
-, AppKit
-, CoreText
-, Security
 , fira-code
 , fontconfig
+, freetype
 , harfbuzz
+, libiconv
+, libxcb
+, llvmPackages
+, python3
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) AppKit CoreText Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "silicon";
   version = "0.5.1";
diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
index 80d68c7ccd7d..50d9edc20eec 100644
--- a/pkgs/tools/networking/edgedb/default.nix
+++ b/pkgs/tools/networking/edgedb/default.nix
@@ -1,20 +1,22 @@
-{ stdenv
-, lib
-, runCommand
-, patchelf
+{ lib
+, stdenv
 , fetchFromGitHub
-, rustPlatform
-, makeWrapper
-, pkg-config
 , curl
-, Security
-, CoreServices
 , libiconv
-, xz
+, makeWrapper
+, patchelf
 , perl
+, pkg-config
+, runCommand
+, rustPlatform
 , substituteAll
+, xz
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "edgedb";
   version = "2.0.1";
diff --git a/pkgs/tools/security/arti/default.nix b/pkgs/tools/security/arti/default.nix
index 103c8aceed82..0e5c44a0f662 100644
--- a/pkgs/tools/security/arti/default.nix
+++ b/pkgs/tools/security/arti/default.nix
@@ -5,9 +5,12 @@
 , pkg-config
 , sqlite
 , openssl
-, CoreServices
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices;
+in
 rustPlatform.buildRustPackage rec {
   pname = "arti";
   version = "1.1.0";
diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index afc2eadb63fc..5e858d867b4b 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -1,8 +1,25 @@
-{ stdenv, substituteAll, lib, buildGoModule, fetchFromGitHub
-, AVFoundation, AudioToolbox, ImageIO, CoreMedia
-, Foundation, CoreGraphics, MediaToolbox, gnupg
+{ lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  gnupg,
+  substituteAll,
+  darwin,
 }:
 
+let
+  # Reasoning for the inherited apple_sdk.frameworks:
+  # 1. specific compiler errors about: AVFoundation, AudioToolbox, MediaToolbox
+  # 2. the rest are added from here:
+  #    https://github.com/keybase/client/blob/68bb8c893c5214040d86ea36f2f86fbb7fac8d39/go/chat/attachments/preview_darwin.go#L7
+  # cgo LDFLAGS: -framework AVFoundation -framework CoreFoundation \
+  #              -framework ImageIO -framework CoreMedia \
+  #              -framework Foundation -framework CoreGraphics -lobjc
+  #  with the exception of CoreFoundation, due to the warning in:
+  #  https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk/frameworks.nix#L25
+  inherit (darwin.apple_sdk.frameworks)  AVFoundation AudioToolbox ImageIO
+    CoreMedia Foundation CoreGraphics MediaToolbox;
+in
 buildGoModule rec {
   pname = "keybase";
   version = "6.0.2";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f49ee54c487..7e6c1a2df5c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -193,9 +193,7 @@ with pkgs;
 
   appindicator-sharp = callPackage ../development/libraries/appindicator-sharp { };
 
-  bindle = callPackage ../servers/bindle {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  bindle = callPackage ../servers/bindle { };
 
   canonicalize-jar = callPackage ../build-support/java/canonicalize-jar.nix { };
   canonicalize-jars-hook = makeSetupHook {
@@ -256,9 +254,7 @@ with pkgs;
 
   _0x =  callPackage ../tools/misc/0x { };
 
-  atuin = callPackage ../tools/misc/atuin {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
+  atuin = callPackage ../tools/misc/atuin { };
 
   automatic-timezoned = callPackage ../tools/system/automatic-timezoned { };
 
@@ -276,9 +272,7 @@ with pkgs;
 
   activate-linux = callPackage ../applications/misc/activate-linux { };
 
-  arti = callPackage ../tools/security/arti {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
+  arti = callPackage ../tools/security/arti { };
 
   authy = callPackage ../applications/misc/authy { };
 
@@ -306,16 +300,14 @@ with pkgs;
 
   bingo = callPackage ../development/tools/bingo {};
 
-  binserve = callPackage ../servers/binserve {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
+  binserve = callPackage ../servers/binserve { };
 
   bootstrap-studio = callPackage ../development/web/bootstrap-studio {};
 
   breakpad = callPackage ../development/misc/breakpad { };
 
   brev-cli = callPackage ../development/misc/brev-cli {
-    buildGoModule = buildGo118Module; # build fails with 1.19
+
   };
 
   buf = callPackage ../development/tools/buf { };
@@ -357,10 +349,7 @@ with pkgs;
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
-  castxml = callPackage ../development/tools/castxml {
-    inherit (llvmPackages) libclang llvm;
-    inherit (python3.pkgs) sphinx;
-  };
+  castxml = callPackage ../development/tools/castxml { };
 
   catatonit = callPackage ../applications/virtualization/catatonit { };
 
@@ -382,9 +371,7 @@ with pkgs;
 
   clj-kondo = callPackage ../development/tools/clj-kondo { };
 
-  cloak = callPackage ../applications/misc/cloak {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  cloak = callPackage ../applications/misc/cloak { };
 
   cmark = callPackage ../development/libraries/cmark { };
 
@@ -392,15 +379,11 @@ with pkgs;
 
   cm256cc = callPackage ../development/libraries/cm256cc {  };
 
-  cocogitto = callPackage ../development/tools/cocogitto {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  cocogitto = callPackage ../development/tools/cocogitto { };
 
   conftest = callPackage ../development/tools/conftest { };
 
-  coldsnap = callPackage ../tools/admin/coldsnap {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  coldsnap = callPackage ../tools/admin/coldsnap { };
 
   colemak-dh = callPackage ../data/misc/colemak-dh { };
 
@@ -458,9 +441,7 @@ with pkgs;
 
   dtv-scan-tables = callPackage ../data/misc/dtv-scan-tables { };
 
-  dufs = callPackage ../servers/http/dufs {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  dufs = callPackage ../servers/http/dufs { };
 
   ea = callPackage ../tools/misc/ea { };
 
@@ -468,9 +449,7 @@ with pkgs;
 
   eclipse-mat = callPackage ../development/tools/eclipse-mat { };
 
-  edgedb = callPackage ../tools/networking/edgedb {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
-  };
+  edgedb = callPackage ../tools/networking/edgedb { };
 
   efficient-compression-tool = callPackage ../tools/compression/efficient-compression-tool { };
 
@@ -508,13 +487,9 @@ with pkgs;
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
 
-  probe-rs-cli = callPackage ../development/tools/rust/probe-rs-cli {
-    inherit (darwin.apple_sdk.frameworks) AppKit;
-  };
+  probe-rs-cli = callPackage ../development/tools/rust/probe-rs-cli { };
 
-  probe-run = callPackage ../development/tools/rust/probe-run {
-    inherit (darwin.apple_sdk.frameworks) AppKit IOKit;
-  };
+  probe-run = callPackage ../development/tools/rust/probe-run { };
 
   mix2nix = callPackage ../development/tools/mix2nix { };
 
@@ -1179,10 +1154,7 @@ with pkgs;
 
   adenum  = callPackage ../tools/security/adenum { };
 
-  adlplug = callPackage ../applications/audio/adlplug {
-    inherit (darwin.apple_sdk.frameworks) Foundation Cocoa Carbon CoreServices ApplicationServices CoreAudio CoreMIDI AudioToolbox Accelerate CoreImage IOKit AudioUnit QuartzCore WebKit DiscRecording CoreAudioKit;
-    jack = libjack2;
-  };
+  adlplug = callPackage ../applications/audio/adlplug { };
   opnplug = adlplug.override {
     type = "OPN";
   };
@@ -2057,9 +2029,7 @@ with pkgs;
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
 
-  mednafen = callPackage ../applications/emulators/mednafen {
-    inherit (darwin) libiconv;
-  };
+  mednafen = callPackage ../applications/emulators/mednafen { };
 
   mednafen-server = callPackage ../applications/emulators/mednafen/server.nix { };
 
@@ -2176,14 +2146,9 @@ with pkgs;
 
   dolphin-emu = callPackage ../applications/emulators/dolphin-emu { };
 
-  dolphin-emu-beta = qt5.callPackage ../applications/emulators/dolphin-emu/master.nix {
-    inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL VideoToolbox;
-    inherit (darwin) moltenvk;
-  };
+  dolphin-emu-beta = qt5.callPackage ../applications/emulators/dolphin-emu/master.nix { };
 
-  dolphin-emu-primehack = qt5.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
-    inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
-  };
+  dolphin-emu-primehack = qt5.callPackage ../applications/emulators/dolphin-emu/primehack.nix { };
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
@@ -2310,9 +2275,7 @@ with pkgs;
 
   ### APPLICATIONS/TERMINAL-EMULATORS
 
-  alacritty = callPackage ../applications/terminal-emulators/alacritty {
-    inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
-  };
+  alacritty = callPackage ../applications/terminal-emulators/alacritty { };
 
   blackbox-terminal = callPackage ../applications/terminal-emulators/blackbox-terminal { };
 
@@ -2342,10 +2305,7 @@ with pkgs;
 
   kermit-terminal = callPackage ../applications/terminal-emulators/kermit-terminal { };
 
-  kitty = callPackage ../applications/terminal-emulators/kitty {
-    harfbuzz = harfbuzz.override { withCoreText = stdenv.isDarwin; };
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
-  };
+  kitty = callPackage ../applications/terminal-emulators/kitty { };
 
   kitty-themes  = callPackage ../misc/kitty-themes {};
 
@@ -2356,7 +2316,6 @@ with pkgs;
   mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm {
     libssh2 = null;
     openssl = null;
-    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa;
   };
 
   mrxvt = callPackage ../applications/terminal-emulators/mrxvt { };
@@ -2404,9 +2363,7 @@ with pkgs;
 
   termonad = callPackage ../applications/terminal-emulators/termonad { };
 
-  tilda = callPackage ../applications/terminal-emulators/tilda {
-    gtk = gtk3;
-  };
+  tilda = callPackage ../applications/terminal-emulators/tilda { };
 
   tilix = callPackage ../applications/terminal-emulators/tilix { };
 
@@ -2414,9 +2371,7 @@ with pkgs;
 
   wayst = callPackage ../applications/terminal-emulators/wayst { };
 
-  wezterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/wezterm {
-    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa CoreGraphics Foundation UserNotifications;
-  };
+  wezterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/wezterm { };
 
   x3270 = callPackage ../applications/terminal-emulators/x3270 { };
 
@@ -2709,9 +2664,7 @@ with pkgs;
 
   betterdiscord-installer = callPackage ../tools/misc/betterdiscord-installer { };
 
-  binocle = callPackage ../applications/misc/binocle {
-    inherit (darwin.apple_sdk.frameworks) AppKit CoreFoundation CoreGraphics CoreVideo Foundation Metal QuartzCore;
-  };
+  binocle = callPackage ../applications/misc/binocle { };
 
   bitwise = callPackage ../tools/misc/bitwise { };
 
@@ -8567,14 +8520,7 @@ with pkgs;
 
   kent = callPackage ../applications/science/biology/kent { };
 
-  keybase = callPackage ../tools/security/keybase {
-    # Reasoning for the inherited apple_sdk.frameworks:
-    # 1. specific compiler errors about: AVFoundation, AudioToolbox, MediaToolbox
-    # 2. the rest are added from here: https://github.com/keybase/client/blob/68bb8c893c5214040d86ea36f2f86fbb7fac8d39/go/chat/attachments/preview_darwin.go#L7
-    #      #cgo LDFLAGS: -framework AVFoundation -framework CoreFoundation -framework ImageIO -framework CoreMedia  -framework Foundation -framework CoreGraphics -lobjc
-    #    with the exception of CoreFoundation, due to the warning in https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk/frameworks.nix#L25
-    inherit (darwin.apple_sdk.frameworks) AVFoundation AudioToolbox ImageIO CoreMedia Foundation CoreGraphics MediaToolbox;
-  };
+  keybase = callPackage ../tools/security/keybase { };
 
   kbfs = callPackage ../tools/security/keybase/kbfs.nix { };
 
@@ -18126,17 +18072,13 @@ with pkgs;
 
   sigrok-cli = callPackage ../development/tools/sigrok-cli { };
 
-  silicon = callPackage ../tools/misc/silicon {
-    inherit (darwin.apple_sdk.frameworks) AppKit CoreText Security;
-  };
+  silicon = callPackage ../tools/misc/silicon { };
 
   simpleTpmPk11 = callPackage ../tools/security/simple-tpm-pk11 { };
 
   slimerjs = callPackage ../development/tools/slimerjs {};
 
-  slint-lsp = callPackage ../development/tools/misc/slint-lsp {
-    inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
-  };
+  slint-lsp = callPackage ../development/tools/misc/slint-lsp { };
 
   sloccount = callPackage ../development/tools/misc/sloccount { };
 
@@ -19648,7 +19590,6 @@ with pkgs;
 
   gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
     callPackage = newScope (gst_all_1 // { libav = pkgs.ffmpeg-headless; });
-    inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Cocoa CoreFoundation CoreMedia CoreServices CoreVideo DiskArbitration Foundation IOKit MediaToolbox OpenGL VideoToolbox;
   });
 
   gusb = callPackage ../development/libraries/gusb { };
@@ -27732,9 +27673,7 @@ with pkgs;
   };
   audaciousQt5 = audacious;
 
-  audacity = darwin.apple_sdk_11_0.callPackage ../applications/audio/audacity {
-    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudioKit;
-  };
+  audacity = darwin.apple_sdk_11_0.callPackage ../applications/audio/audacity { };
 
   audio-recorder = callPackage ../applications/audio/audio-recorder { };
 
