From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gst_1_all.gst-plugins-good: Remove gstreamer dev output from closure
Date: Fri, 26 Feb 2021 17:11:00 +0000
Message-ID: <114486.patch.f55a0a749c96@nixpkgs.nixlore.dev>
In-Reply-To: <114486@nixpkgs.nixlore.dev>
References: <114486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114486/commits/f55a0a749c9639b1a330212cb22de242e8a8c451
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/default.nix      | 2 +-
 pkgs/development/libraries/gstreamer/good/default.nix | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 1fdd67d836e7..8a931e0e7ef0 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -7,7 +7,7 @@ rec {
 
   gst-plugins-base = callPackage ./base { inherit gstreamer; };
 
-  gst-plugins-good = callPackage ./good { inherit gst-plugins-base; };
+  gst-plugins-good = callPackage ./good { inherit gstreamer gst-plugins-base; };
 
   gst-plugins-bad = callPackage ./bad { inherit gst-plugins-base; };
 
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 3ab25863a808..8c0702a455c9 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -42,6 +42,8 @@
 , xorg
 , libgudev
 , wavpack
+, gstreamer
+, removeReferencesTo
 }:
 
 assert gtkSupport -> gtk3 != null;
@@ -68,6 +70,7 @@ stdenv.mkDerivation rec {
     ninja
     gettext
     nasm
+    removeReferencesTo
   ] ++ optionals stdenv.isLinux [
     wayland-protocols
   ];
@@ -147,6 +150,11 @@ stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
+  # Remove references to gstreamer.dev
+  postInstall = ''
+    remove-references-to -t ${gstreamer.dev} $out/lib/gstreamer-1.0/libgstrtpmanager.so
+  '';
+
   NIX_LDFLAGS = [
     # linking error on Darwin
     # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
