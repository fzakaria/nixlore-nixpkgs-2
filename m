From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] enlightenment.rage: move to pkgs/desktops/enlightenment/rage/
Date: Fri, 31 Jul 2020 13:09:20 +0000
Message-ID: <94336.patch.435a50be50d8@nixpkgs.nixlore.dev>
In-Reply-To: <94336@nixpkgs.nixlore.dev>
References: <94336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94336/commits/435a50be50d86183488833d4042efe5bcc05fcc6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix      |  2 +-
 pkgs/desktops/enlightenment/rage.nix         | 37 --------------------
 pkgs/desktops/enlightenment/rage/default.nix | 37 ++++++++++++++++++++
 3 files changed, 38 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/desktops/enlightenment/rage.nix
 create mode 100644 pkgs/desktops/enlightenment/rage/default.nix

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index f95d75a25e1b..2c68a9841ea5 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -9,6 +9,6 @@
   #### APPLICATIONS
   econnman = callPackage ./econnman { };
   terminology = callPackage ./terminology { };
-  rage = callPackage ./rage.nix { };
+  rage = callPackage ./rage { };
   ephoto = callPackage ./ephoto.nix { };
 }
diff --git a/pkgs/desktops/enlightenment/rage.nix b/pkgs/desktops/enlightenment/rage.nix
deleted file mode 100644
index 3c4de19fa919..000000000000
--- a/pkgs/desktops/enlightenment/rage.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, fetchurl, meson, ninja, pkgconfig, efl, gst_all_1, pcre, mesa, wrapGAppsHook }:
-
-stdenv.mkDerivation rec {
-  pname = "rage";
-  version = "0.3.1";
-
-  src = fetchurl {
-    url = "http://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "04fdk23bbgvni212zrfy4ndg7vmshbsjgicrhckdvhay87pk9i75";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkgconfig
-    mesa.dev
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    efl
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-libav
-    pcre
-  ];
-
-  meta = {
-    description = "Video + Audio player along the lines of mplayer";
-    homepage = "https://enlightenment.org/";
-    maintainers = with stdenv.lib.maintainers; [ matejc ftrvxmtrx romildo ];
-    platforms = stdenv.lib.platforms.linux;
-    license = stdenv.lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/desktops/enlightenment/rage/default.nix b/pkgs/desktops/enlightenment/rage/default.nix
new file mode 100644
index 000000000000..3c4de19fa919
--- /dev/null
+++ b/pkgs/desktops/enlightenment/rage/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, meson, ninja, pkgconfig, efl, gst_all_1, pcre, mesa, wrapGAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "rage";
+  version = "0.3.1";
+
+  src = fetchurl {
+    url = "http://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
+    sha256 = "04fdk23bbgvni212zrfy4ndg7vmshbsjgicrhckdvhay87pk9i75";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    mesa.dev
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    efl
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-libav
+    pcre
+  ];
+
+  meta = {
+    description = "Video + Audio player along the lines of mplayer";
+    homepage = "https://enlightenment.org/";
+    maintainers = with stdenv.lib.maintainers; [ matejc ftrvxmtrx romildo ];
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.bsd2;
+  };
+}
