From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gstreamer: combineWrappersInfo to all of them
Date: Fri, 05 Nov 2021 09:15:21 +0000
Message-ID: <144722.patch.5be1a5fdb5b6@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/5be1a5fdb5b63337f67f24a9823f280b052d24e1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix   | 8 ++++++++
 pkgs/development/libraries/gstreamer/base/default.nix  | 9 +++++++++
 pkgs/development/libraries/gstreamer/good/default.nix  | 8 ++++++++
 pkgs/development/libraries/gstreamer/libav/default.nix | 8 ++++++++
 pkgs/development/libraries/gstreamer/ugly/default.nix  | 8 ++++++++
 pkgs/development/libraries/gstreamer/vaapi/default.nix | 8 ++++++++
 pkgs/development/libraries/qt-5/modules/qtbase.nix     | 1 +
 7 files changed, 50 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index de6ccd153780..c5a222c2dd5a 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -305,6 +305,14 @@ stdenv.mkDerivation rec {
     patchShebangs \
       scripts/extract-release-date-from-doap-file.py
   '';
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   # This package has some `_("string literal")` string formats
   # that trip up clang with format security enabled.
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 52e2c3d00edf..f4380d41f73e 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl
 , lib
+, makeWrapperAuto
 , pkg-config
 , meson
 , ninja
@@ -98,6 +99,14 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     gstreamer
   ];
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index bc1656c191a4..ed0904827260 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -116,6 +116,14 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals enableJack [
     libjack2
   ];
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
index 009a1555f770..4c918e445926 100644
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/libav/default.nix
@@ -36,6 +36,14 @@ stdenv.mkDerivation rec {
     gst-plugins-base
     libav
   ];
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   mesonFlags = [
     "-Ddoc=disabled" # `hotdoc` not packaged in nixpkgs as of writing
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index 049e8a99f095..8d77867bafb6 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -56,6 +56,14 @@ stdenv.mkDerivation rec {
     CoreFoundation
     DiskArbitration
   ];
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   mesonFlags = [
     "-Ddoc=disabled" # `hotdoc` not packaged in nixpkgs as of writing
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 19e65c5a75eb..6e574c5cc67a 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -64,6 +64,14 @@ stdenv.mkDerivation rec {
     libvpx
     python3
   ];
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    inherit buildInputs propagatedBuildInputs;
+    envInfo = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = [
+        "@out@/lib/gstreamer-1.0"
+      ];
+    };
+  };
 
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0d82acc70929..4d14a77de93c 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -1,5 +1,6 @@
 { stdenv, lib
 , src, patches, version, qtCompatVersion
+, makeWrapperAuto
 
 , coreutils, bison, flex, gdb, gperf, lndir, perl, pkg-config, python3
 , which
