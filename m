From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawPlugins: init
Date: Fri, 05 Jun 2020 15:22:24 +0000
Message-ID: <89547.patch.374b09940c63@nixpkgs.nixlore.dev>
In-Reply-To: <89547@nixpkgs.nixlore.dev>
References: <89547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89547/commits/374b09940c63e5df0cb9477d021ab239a6fbffb6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new package set for DAW plugins such as LV2 plugins.

We have quite a lot of plugins, but they're spread out. Some
time ago someone even noticed we had a plugin twice. Let's
put them all together in a set.
---
 pkgs/top-level/all-packages.nix | 35 ++----------------------
 pkgs/top-level/daw-plugins.nix  | 48 +++++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/top-level/daw-plugins.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7fc5edf06b3..6ad8ff7c3041 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6345,8 +6345,6 @@ in
 
   rkflashtool = callPackage ../tools/misc/rkflashtool { };
 
-  rkrlv2 = callPackage ../applications/audio/rkrlv2 {};
-
   rmlint = callPackage ../tools/misc/rmlint {
     inherit (pythonPackages) sphinx;
   };
@@ -6630,8 +6628,6 @@ in
 
   sipsak = callPackage ../tools/networking/sipsak { };
 
-  sisco.lv2 = callPackage ../applications/audio/sisco.lv2 { };
-
   sit = callPackage ../applications/version-management/sit {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
@@ -14459,6 +14455,8 @@ in
 
   lv2 = callPackage ../development/libraries/audio/lv2 { };
 
+  dawPlugins = callPackage ./daw-plugins.nix { };
+
   lvtk = callPackage ../development/libraries/audio/lvtk { };
 
   qm-dsp = callPackage ../development/libraries/audio/qm-dsp { };
@@ -18625,8 +18623,6 @@ in
 
   AMB-plugins = callPackage ../applications/audio/AMB-plugins { };
 
-  ams-lv2 = callPackage ../applications/audio/ams-lv2 { };
-
   amsn = callPackage ../applications/networking/instant-messengers/amsn { };
 
   androidStudioPackages = recurseIntoAttrs
@@ -19388,8 +19384,6 @@ in
 
   eterm = callPackage ../applications/misc/eterm { };
 
-  eteroj.lv2 = libsForQt5.callPackage ../applications/audio/eteroj.lv2 { };
-
   etesync-dav = callPackage ../applications/misc/etesync-dav {};
 
   etherape = callPackage ../applications/networking/sniffers/etherape { };
@@ -19987,10 +19981,6 @@ in
 
   gxmessage = callPackage ../applications/misc/gxmessage { };
 
-  gxmatcheq-lv2 = callPackage ../applications/audio/gxmatcheq-lv2 { };
-
-  gxplugins-lv2 = callPackage ../applications/audio/gxplugins-lv2 { };
-
   hackrf = callPackage ../applications/radio/hackrf { };
 
   hakuneko = callPackage ../tools/misc/hakuneko { };
@@ -20307,8 +20297,6 @@ in
 
   irssi_fish = callPackage ../applications/networking/irc/irssi/fish { };
 
-  ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
-
   bip = callPackage ../applications/networking/irc/bip { };
 
   j4-dmenu-desktop = callPackage ../applications/misc/j4-dmenu-desktop { };
@@ -20714,19 +20702,6 @@ in
 
   mail-notification = callPackage ../desktops/gnome-2/desktop/mail-notification {};
 
-  magnetophonDSP = {
-    CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
-    CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
-    ConstantDetuneChorus  = callPackage ../applications/audio/magnetophonDSP/ConstantDetuneChorus { };
-    faustCompressors =  callPackage ../applications/audio/magnetophonDSP/faustCompressors { };
-    LazyLimiter = callPackage ../applications/audio/magnetophonDSP/LazyLimiter { };
-    MBdistortion = callPackage ../applications/audio/magnetophonDSP/MBdistortion { };
-    pluginUtils = callPackage ../applications/audio/magnetophonDSP/pluginUtils  { };
-    RhythmDelay = callPackage ../applications/audio/magnetophonDSP/RhythmDelay { };
-    VoiceOfFaust = callPackage ../applications/audio/magnetophonDSP/VoiceOfFaust { };
-    shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand  { };
-  };
-
   makeself = callPackage ../applications/misc/makeself { };
 
   mako = callPackage ../applications/misc/mako { };
@@ -20760,8 +20735,6 @@ in
 
   mcpp = callPackage ../development/compilers/mcpp { };
 
-  mda_lv2 = callPackage ../applications/audio/mda-lv2 { };
-
   mediainfo = callPackage ../applications/misc/mediainfo { };
 
   mediainfo-gui = callPackage ../applications/misc/mediainfo-gui { };
@@ -20793,8 +20766,6 @@ in
 
   meshlab = libsForQt5.callPackage ../applications/graphics/meshlab { };
 
-  metersLv2 = callPackage ../applications/audio/meters_lv2 { };
-
   mhwaveedit = callPackage ../applications/audio/mhwaveedit {};
 
   michabo = libsForQt5.callPackage ../applications/misc/michabo { };
@@ -22193,8 +22164,6 @@ in
 
   sunvox = callPackage ../applications/audio/sunvox { };
 
-  swh_lv2 = callPackage ../applications/audio/swh-lv2 { };
-
   swift-im = libsForQt5.callPackage ../applications/networking/instant-messengers/swift-im {
     inherit (gnome2) GConf;
     boost = boost168;
diff --git a/pkgs/top-level/daw-plugins.nix b/pkgs/top-level/daw-plugins.nix
new file mode 100644
index 000000000000..9325f46c9861
--- /dev/null
+++ b/pkgs/top-level/daw-plugins.nix
@@ -0,0 +1,48 @@
+# DAW plugins
+# ===========
+#
+# This file contains various DAW plugins, e.g. those for LV2.
+#
+
+{ lib, pkgs }:
+
+lib.makeExtensible (self: with self; let
+
+  callPackage = pkgs.newScope self;
+
+in {
+
+  inherit callPackage;
+
+  CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
+  CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
+  ConstantDetuneChorus  = callPackage ../applications/audio/magnetophonDSP/ConstantDetuneChorus { };
+  faustCompressors =  callPackage ../applications/audio/magnetophonDSP/faustCompressors { };
+  LazyLimiter = callPackage ../applications/audio/magnetophonDSP/LazyLimiter { };
+  MBdistortion = callPackage ../applications/audio/magnetophonDSP/MBdistortion { };
+  pluginUtils = callPackage ../applications/audio/magnetophonDSP/pluginUtils  { };
+  RhythmDelay = callPackage ../applications/audio/magnetophonDSP/RhythmDelay { };
+  VoiceOfFaust = callPackage ../applications/audio/magnetophonDSP/VoiceOfFaust { };
+  shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand  { };
+
+  ams-lv2 = callPackage ../applications/audio/ams-lv2 { };
+
+  eteroj.lv2 = libsForQt5.callPackage ../applications/audio/eteroj.lv2 { };
+
+  gxmatcheq-lv2 = callPackage ../applications/audio/gxmatcheq-lv2 { };
+
+  gxplugins-lv2 = callPackage ../applications/audio/gxplugins-lv2 { };
+
+  ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
+
+  mda_lv2 = callPackage ../applications/audio/mda-lv2 { };
+
+  metersLv2 = callPackage ../applications/audio/meters_lv2 { };
+
+  rkrlv2 = callPackage ../applications/audio/rkrlv2 {};
+
+  sisco.lv2 = callPackage ../applications/audio/sisco.lv2 { };
+
+  swh_lv2 = callPackage ../applications/audio/swh-lv2 { };
+
+})
\ No newline at end of file
