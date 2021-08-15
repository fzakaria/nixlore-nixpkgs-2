From: "Jasper" <39903+jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Disable UPnP on Darwin
Date: Sun, 15 Aug 2021 00:59:56 +0000
Message-ID: <134091.patch.ff117605240a@nixpkgs.nixlore.dev>
In-Reply-To: <134091@nixpkgs.nixlore.dev>
References: <134091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134091/commits/ff117605240aa139414623b554c44d0a71a1c443
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnice/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libnice/default.nix b/pkgs/development/libraries/libnice/default.nix
index 2d83497753d1..541e298de1a8 100644
--- a/pkgs/development/libraries/libnice/default.nix
+++ b/pkgs/development/libraries/libnice/default.nix
@@ -12,6 +12,7 @@
 , glib
 , gst_all_1
 , openssl
+, gupnp-igd ? !stdenv.isDarwin
 }:
 
 stdenv.mkDerivation rec {
@@ -52,7 +53,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     openssl
-  ];
+  ] ++ optional !stdenv.isDarwin gupnp-igd;
 
   propagatedBuildInputs = [
     glib
@@ -61,7 +62,9 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dgtk_doc=enabled" # Disabled by default as of libnice-0.1.15
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-  ];
+  ] ++ (if stdenv.isDarwin then [
+    "-Dgupnp=disabled" # gupnp-igd does not build on Darwin
+  ] else []);
 
   # Tests are flaky
   # see https://github.com/NixOS/nixpkgs/pull/53293#issuecomment-453739295
@@ -77,7 +80,7 @@ stdenv.mkDerivation rec {
       It provides a GLib-based library, libnice and a Glib-free library,
       libstun as well as GStreamer elements.'';
     homepage = "https://libnice.freedesktop.org/";
-    platforms = platforms.linux;
+    platforms = platforms.all;
     license = with licenses; [ lgpl21 mpl11 ];
   };
 }
