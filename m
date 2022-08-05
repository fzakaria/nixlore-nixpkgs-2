From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gst-vosk: init at 0.1.0
Date: Fri, 05 Aug 2022 13:10:29 +0000
Message-ID: <185255.patch.3efa7f5f01ed@nixpkgs.nixlore.dev>
In-Reply-To: <185255@nixpkgs.nixlore.dev>
References: <185255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185255/commits/3efa7f5f01ed76b798d96476fc53fe32b6f7ae13
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gst-vosk/default.nix            | 45 +++++++++++++++++
 .../libraries/gst-vosk/unvendor-vosk.patch    | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/libraries/gst-vosk/default.nix
 create mode 100644 pkgs/development/libraries/gst-vosk/unvendor-vosk.patch

diff --git a/pkgs/development/libraries/gst-vosk/default.nix b/pkgs/development/libraries/gst-vosk/default.nix
new file mode 100644
index 000000000000..d1e738c7398d
--- /dev/null
+++ b/pkgs/development/libraries/gst-vosk/default.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchurl
+, meson
+, ninja
+, pkg-config
+, gst_all_1
+, vosk-api
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gst-vosk";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "PhilippeRo";
+    repo = "gst-vosk";
+    rev = version;
+    sha256 = "Ez0TS/WMexj45h1rpvrNAsl6ZKPuwsG9bqZBxrBE4jo=";
+  };
+
+  patches = [
+    ./unvendor-vosk.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    vosk-api
+  ];
+
+  meta = with lib; {
+    description = "GStreamer plug-in for VOSK";
+    homepage = "https://github.com/PhilippeRo/gst-vosk";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = vosk-api.meta.platforms;
+  };
+}
diff --git a/pkgs/development/libraries/gst-vosk/unvendor-vosk.patch b/pkgs/development/libraries/gst-vosk/unvendor-vosk.patch
new file mode 100644
index 000000000000..1e09d8bcc8ca
--- /dev/null
+++ b/pkgs/development/libraries/gst-vosk/unvendor-vosk.patch
@@ -0,0 +1,49 @@
+diff --git a/meson.build b/meson.build
+index 866d5b3..f46f94f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -42,5 +42,4 @@ configure_file(
+ )
+ 
+ subdir('src')
+-subdir('vosk')
+ subdir('po')
+diff --git a/src/gstvosk.c b/src/gstvosk.c
+index ffc9340..47a5cb9 100644
+--- a/src/gstvosk.c
++++ b/src/gstvosk.c
+@@ -25,7 +25,6 @@
+ #include <gst/gst.h>
+ 
+ #include "gstvosk.h"
+-#include "vosk-api.h"
+ #include "../gst-vosk-config.h"
+ 
+ GST_DEBUG_CATEGORY_STATIC (gst_vosk_debug);
+diff --git a/src/gstvosk.h b/src/gstvosk.h
+index 855e5c1..b7cbbff 100644
+--- a/src/gstvosk.h
++++ b/src/gstvosk.h
+@@ -23,7 +23,7 @@
+ #include <gio/gio.h>
+ #include <gst/gst.h>
+ 
+-#include "vosk-api.h"
++#include "vosk_api.h"
+ 
+ G_BEGIN_DECLS
+ 
+diff --git a/src/meson.build b/src/meson.build
+index a1e5ea0..df0da58 100644
+--- a/src/meson.build
++++ b/src/meson.build
+@@ -4,8 +4,7 @@ gst_vosk_sources = [
+ 
+ vosk_libdir = meson.project_source_root() / 'vosk'
+ vosk_dep = declare_dependency(
+-	dependencies : cc.find_library('vosk', dirs : vosk_libdir),
+-	include_directories : include_directories('../vosk/'),
++	dependencies : cc.find_library('vosk'),
+ )
+ 
+ gstvosk = library('gstvosk',
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0306bf5d7d2..e9b0fda3eb76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18108,6 +18108,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Cocoa CoreFoundation CoreMedia CoreServices CoreVideo DiskArbitration Foundation IOKit MediaToolbox OpenGL VideoToolbox;
   });
 
+  gst-vosk = callPackage ../development/libraries/gst-vosk { };
+
   gusb = callPackage ../development/libraries/gusb { };
 
   qt-mobility = callPackage ../development/libraries/qt-mobility {};
