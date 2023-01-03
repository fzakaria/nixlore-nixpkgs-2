From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] treewide: pin to fmt_7
Date: Tue, 03 Jan 2023 03:02:43 +0000
Message-ID: <208834.patch.8c11effee2cb@nixpkgs.nixlore.dev>
In-Reply-To: <208834@nixpkgs.nixlore.dev>
References: <208834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208834/commits/8c11effee2cb3fdece23a5d28147156647f55963
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin all packages using the default fmt to the older fmt_7.
---
 .../instant-messengers/jami/default.nix       |  3 +-
 pkgs/games/0ad/default.nix                    |  4 +-
 pkgs/top-level/all-packages.nix               | 73 +++++++++++++++----
 pkgs/top-level/python-packages.nix            |  8 +-
 4 files changed, 68 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
index ea898c0da8c9..4bfd71960584 100644
--- a/pkgs/applications/networking/instant-messengers/jami/default.nix
+++ b/pkgs/applications/networking/instant-messengers/jami/default.nix
@@ -10,6 +10,7 @@
 , jack
 , udev
 , qt6Packages
+, fmt
 }:
 
 let
@@ -105,7 +106,7 @@ rec {
   };
 
   jami-daemon = callPackage ./daemon.nix {
-    inherit version src udev jack jami-meta ffmpeg-jami pjsip-jami opendht-jami;
+    inherit version src udev jack jami-meta ffmpeg-jami pjsip-jami opendht-jami fmt;
   };
 
   jami-client = qt6Packages.callPackage ./client.nix {
diff --git a/pkgs/games/0ad/default.nix b/pkgs/games/0ad/default.nix
index 860db7c6d5ae..7f34874e81c2 100644
--- a/pkgs/games/0ad/default.nix
+++ b/pkgs/games/0ad/default.nix
@@ -1,9 +1,9 @@
-{ wxGTK, stdenv, newScope }:
+{ wxGTK, fmt, stdenv, newScope }:
 let
   callPackage = newScope self;
 
   self = {
-    zeroad-unwrapped = callPackage ./game.nix { inherit wxGTK stdenv; };
+    zeroad-unwrapped = callPackage ./game.nix { inherit wxGTK fmt stdenv; };
 
     zeroad-data = callPackage ./data.nix { inherit stdenv; };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd146107354f..4950f76c3934 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1191,6 +1191,7 @@ with pkgs;
 
   adlplug = callPackage ../applications/audio/adlplug {
     inherit (darwin.apple_sdk.frameworks) Foundation Cocoa Carbon CoreServices ApplicationServices CoreAudio CoreMIDI AudioToolbox Accelerate CoreImage IOKit AudioUnit QuartzCore WebKit DiscRecording CoreAudioKit;
+    fmt = fmt_7;
     jack = libjack2;
   };
   opnplug = adlplug.override {
@@ -2112,6 +2113,7 @@ with pkgs;
 
   pcsx2 = callPackage ../applications/emulators/pcsx2 {
     wxGTK = wxGTK30;
+    fmt = fmt_7;
   };
 
   pcsxr = callPackage ../applications/emulators/pcsxr { };
@@ -2209,6 +2211,7 @@ with pkgs;
 
   dolphin-emu-primehack = qt5.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
     inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
+    fmt = fmt_7;
   };
 
   ### APPLICATIONS/EMULATORS/RETROARCH
@@ -4043,7 +4046,9 @@ with pkgs;
 
   wdomirror = callPackage ../tools/wayland/wdomirror { };
 
-  wdt = callPackage ../applications/networking/sync/wdt { };
+  wdt = callPackage ../applications/networking/sync/wdt {
+    fmt = fmt_7;
+  };
 
   wl-clipboard = callPackage ../tools/wayland/wl-clipboard { };
 
@@ -5790,6 +5795,7 @@ with pkgs;
   libceph = ceph.lib;
   inherit (callPackages ../tools/filesystems/ceph {
     lua = lua5_4;
+    fmt = fmt_7;
   })
     ceph
     ceph-client;
@@ -6926,7 +6932,10 @@ with pkgs;
 
   eris-go = callPackage ../servers/eris-go { };
 
-  ericw-tools = callPackage ../applications/misc/ericw-tools { stdenv = gcc10StdenvCompat; };
+  ericw-tools = callPackage ../applications/misc/ericw-tools {
+    stdenv = gcc10StdenvCompat;
+    fmt = fmt_7;
+  };
 
   cryfs = callPackage ../tools/filesystems/cryfs { };
 
@@ -7069,11 +7078,15 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5 = libsForQt5.callPackage ../tools/inputmethods/fcitx5 { };
+  fcitx5 = libsForQt5.callPackage ../tools/inputmethods/fcitx5 {
+    fmt = fmt_7;
+  };
 
   fcitx5-with-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/with-addons.nix { };
 
-  fcitx5-chinese-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
+  fcitx5-chinese-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix {
+    fmt = fmt_7;
+  };
 
   fcitx5-mozc = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-mozc.nix {
     abseil-cpp = abseil-cpp.override {
@@ -7091,9 +7104,13 @@ with pkgs;
 
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
-  fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix { };
+  fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix {
+    fmt = fmt_7;
+  };
 
-  fcitx5-gtk = callPackage ../tools/inputmethods/fcitx5/fcitx5-gtk.nix { };
+  fcitx5-gtk = callPackage ../tools/inputmethods/fcitx5/fcitx5-gtk.nix {
+    fmt = fmt_7;
+  };
 
   fcitx5-hangul = callPackage ../tools/inputmethods/fcitx5/fcitx5-hangul.nix { };
 
@@ -10267,6 +10284,7 @@ with pkgs;
 
   opendht = callPackage ../development/libraries/opendht  {
     inherit (darwin.apple_sdk.frameworks) Security;
+    fmt = fmt_7;
   };
 
   opendkim = callPackage ../development/libraries/opendkim { };
@@ -12551,7 +12569,9 @@ with pkgs;
 
   trdl-client = callPackage ../tools/misc/trdl-client { };
 
-  trenchbroom = libsForQt5.callPackage ../applications/misc/trenchbroom { };
+  trenchbroom = libsForQt5.callPackage ../applications/misc/trenchbroom {
+    fmt = fmt_7;
+  };
 
   trickle = callPackage ../tools/networking/trickle {};
 
@@ -15363,6 +15383,7 @@ with pkgs;
 
   rocsolver = callPackage ../development/libraries/rocsolver {
     stdenv = rocmClangStdenv;
+    fmt = fmt_7;
   };
 
   rocm-opencl-runtime = callPackage ../development/libraries/rocm-opencl-runtime {
@@ -18855,6 +18876,7 @@ with pkgs;
 
   bencode = callPackage ../development/libraries/bencode {
     stdenv = gcc10StdenvCompat;
+    fmt = fmt_7;
   };
 
   bencodetools = callPackage ../development/libraries/bencodetools { };
@@ -21961,7 +21983,9 @@ with pkgs;
 
   minizip-ng = callPackage ../development/libraries/minizip-ng { };
 
-  mkvtoolnix = libsForQt5.callPackage ../applications/video/mkvtoolnix { };
+  mkvtoolnix = libsForQt5.callPackage ../applications/video/mkvtoolnix {
+    fmt = fmt_7;
+  };
 
   mkvtoolnix-cli = mkvtoolnix.override {
     withGUI = false;
@@ -24411,6 +24435,7 @@ with pkgs;
 
   inherit (callPackages ../servers/mpd {
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AudioUnit;
+    fmt = fmt_7;
   }) mpd mpd-small mpdWithFeatures;
 
   libmpdclient = callPackage ../servers/mpd/libmpdclient.nix { };
@@ -25664,7 +25689,9 @@ with pkgs;
 
   kmscube = callPackage ../os-specific/linux/kmscube { };
 
-  kmsxx = callPackage ../development/libraries/kmsxx { };
+  kmsxx = callPackage ../development/libraries/kmsxx {
+    fmt = fmt_7;
+  };
 
   latencytop = callPackage ../os-specific/linux/latencytop { };
 
@@ -31305,7 +31332,9 @@ with pkgs;
 
   oroborus = callPackage ../applications/window-managers/oroborus {};
 
-  osm2pgsql = callPackage ../tools/misc/osm2pgsql { };
+  osm2pgsql = callPackage ../tools/misc/osm2pgsql {
+    fmt = fmt_7;
+  };
 
   ostinato = libsForQt5.callPackage ../applications/networking/ostinato { };
 
@@ -31633,7 +31662,9 @@ with pkgs;
     boost = boost175;
   };
 
-  openimageio = darwin.apple_sdk_11_0.callPackage ../development/libraries/openimageio { };
+  openimageio = darwin.apple_sdk_11_0.callPackage ../development/libraries/openimageio {
+    fmt = fmt_7;
+  };
 
   openjump = callPackage ../applications/misc/openjump { };
 
@@ -32504,7 +32535,9 @@ with pkgs;
 
   wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };
 
-  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
+  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi {
+    fmt = fmt_7;
+  };
 
   stag = callPackage ../applications/misc/stag {
     curses = ncurses;
@@ -34183,6 +34216,7 @@ with pkgs;
   litecoin  = libsForQt5.callPackage ../applications/blockchains/litecoin {
     inherit (darwin.apple_sdk.frameworks) AppKit;
     boost = pkgs.boost174;
+    fmt = fmt_7;
   };
   litecoind = litecoin.override { withGui = false; };
 
@@ -34643,6 +34677,7 @@ with pkgs;
     SDL2 = SDL2.override {
       withStatic = true;
     };
+    fmt = fmt_7;
   };
 
   dhewm3 = callPackage ../games/dhewm3 { };
@@ -34667,7 +34702,9 @@ with pkgs;
     d1x-rebirth-full
     d2x-rebirth-full;
 
-  easyrpg-player = callPackage ../games/easyrpg-player { };
+  easyrpg-player = callPackage ../games/easyrpg-player {
+    fmt = fmt_7;
+  };
 
   eboard = callPackage ../games/eboard { };
 
@@ -35577,6 +35614,7 @@ with pkgs;
 
   zeroadPackages = recurseIntoAttrs (callPackage ../games/0ad {
     wxGTK = wxGTK32;
+    fmt = fmt_7;
   });
 
   zeroad = zeroadPackages.zeroad;
@@ -35708,7 +35746,9 @@ with pkgs;
 
   cp2k = callPackage ../applications/science/chemistry/cp2k { };
 
-  d-seams = callPackage ../applications/science/chemistry/d-seams {};
+  d-seams = callPackage ../applications/science/chemistry/d-seams {
+    fmt = fmt_7;
+  };
 
   ergoscf = callPackage ../applications/science/chemistry/ergoscf { };
 
@@ -37291,7 +37331,9 @@ with pkgs;
 
   kompose = callPackage ../applications/networking/cluster/kompose { };
 
-  kompute = callPackage ../development/libraries/kompute { };
+  kompute = callPackage ../development/libraries/kompute {
+    fmt = fmt_7;
+  };
 
   kontemplate = callPackage ../applications/networking/cluster/kontemplate { };
 
@@ -38608,6 +38650,7 @@ with pkgs;
     # TODO: remove once `udev` is `systemdMinimal` everywhere.
     udev = systemdMinimal;
     jack = libjack2;
+    fmt = fmt_7;
   };
   inherit (jami) jami-daemon jami-client;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cc0f49178e9..866bab8a9ff7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9656,7 +9656,9 @@ self: super: with self; {
 
   qiskit = callPackage ../development/python-modules/qiskit { };
 
-  qiskit-aer = callPackage ../development/python-modules/qiskit-aer { };
+  qiskit-aer = callPackage ../development/python-modules/qiskit-aer {
+    fmt = pkgs.fmt_7;
+  };
 
   qiskit-finance = callPackage ../development/python-modules/qiskit-finance { };
 
@@ -12007,7 +12009,9 @@ self: super: with self; {
 
   volvooncall = callPackage ../development/python-modules/volvooncall { };
 
-  vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { };
+  vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit {
+    fmt = pkgs.fmt_7;
+  };
 
   vpk = callPackage ../development/python-modules/vpk { };
 
