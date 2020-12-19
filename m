From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.phonon-backend-gstreamer: add missing deps
Date: Sat, 19 Dec 2020 11:44:27 +0000
Message-ID: <107193.patch.07bfe6866136@nixpkgs.nixlore.dev>
In-Reply-To: <107193@nixpkgs.nixlore.dev>
References: <107193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107193/commits/07bfe68661367eaca0382db28272edb734fac933
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the majority of dependencies reported as not found, except of
CDDA support and GStreamer netbuffer support.
---
 .../libraries/phonon/backends/gstreamer.nix   | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/phonon/backends/gstreamer.nix b/pkgs/development/libraries/phonon/backends/gstreamer.nix
index 5c0901596b04..37c14d8e0039 100644
--- a/pkgs/development/libraries/phonon/backends/gstreamer.nix
+++ b/pkgs/development/libraries/phonon/backends/gstreamer.nix
@@ -1,5 +1,19 @@
-{ stdenv, lib, fetchurl, cmake, gst_all_1, phonon, pkgconfig
-, extra-cmake-modules, qttools, qtbase, qtx11extras
+{ stdenv, lib, fetchurl
+, cmake
+, elfutils # for libdw
+, gst_all_1
+, libselinux
+, libsepol
+, libunwind
+, orc
+, pcre
+, phonon
+, pkgconfig
+, util-linuxMinimal ? null # for libmount
+, extra-cmake-modules
+, qttools
+, qtbase
+, qtx11extras
 , debug ? false
 }:
 
@@ -45,11 +59,19 @@ stdenv.mkDerivation rec {
     ];
 
   buildInputs = with gst_all_1; [
+    elfutils # for libdw
     gstreamer
     gst-plugins-base
+    libunwind
+    orc
+    pcre
     phonon
     qtbase
     qtx11extras
+  ] ++ optionals stdenv.isLinux [
+    libselinux
+    libsepol
+    util-linuxMinimal # for libmount
   ];
 
   nativeBuildInputs = [
