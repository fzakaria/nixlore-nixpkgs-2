From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gst_1_all.gst-plugins-bad: Remove gstreamer dev output from closure
Date: Fri, 26 Feb 2021 17:11:01 +0000
Message-ID: <114486.patch.05c49ea8c3a7@nixpkgs.nixlore.dev>
In-Reply-To: <114486@nixpkgs.nixlore.dev>
References: <114486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114486/commits/05c49ea8c3a7cb6d01735fc8b59942011015d915
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 9 +++++++++
 pkgs/development/libraries/gstreamer/default.nix     | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 178bf64f5c29..17081473191c 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -79,6 +79,8 @@
 , x265
 , libxml2
 , srt
+, gstreamer
+, removeReferencesTo
 }:
 
 assert faacSupport -> faac != null;
@@ -108,6 +110,7 @@ in stdenv.mkDerivation rec {
     python3
     gettext
     gobject-introspection
+    removeReferencesTo
   ] ++ optionals stdenv.isLinux [
     wayland # for wayland-scanner
   ];
@@ -285,6 +288,12 @@ in stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
+  # Remove references to gstreamer.dev
+  postInstall = ''
+    remove-references-to -t ${gstreamer.dev} $out/lib/gstreamer-1.0/libgstdvbsubenc.so
+    remove-references-to -t ${gstreamer.dev} $out/lib/libgstcodecparsers-1.0.so.0.*.0
+  '';
+
   # This package has some `_("string literal")` string formats
   # that trip up clang with format security enabled.
   hardeningDisable = [ "format" ];
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 8a931e0e7ef0..d52b8aebecf9 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -9,7 +9,7 @@ rec {
 
   gst-plugins-good = callPackage ./good { inherit gstreamer gst-plugins-base; };
 
-  gst-plugins-bad = callPackage ./bad { inherit gst-plugins-base; };
+  gst-plugins-bad = callPackage ./bad { inherit gstreamer gst-plugins-base; };
 
   gst-plugins-ugly = callPackage ./ugly { inherit gst-plugins-base; };
 
