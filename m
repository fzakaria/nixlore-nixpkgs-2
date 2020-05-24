From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/36] More requested changes
Date: Sun, 24 May 2020 10:51:53 +0000
Message-ID: <88767.patch.b23b39d60ec6@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/b23b39d60ec6c3d6d13bc0bb63e9b58bdfcec085
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/phoc/default.nix       |  1 -
 .../applications/misc/squeekboard/default.nix | 22 ++++++++--------
 .../window-managers/phosh/default.nix         | 25 +++----------------
 3 files changed, 14 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index d42219c91c4f..3541e4571c0b 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cmake
     meson
     ninja
     pkgconfig
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index b05a2dbd6d75..535fbd41a8ce 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -32,6 +32,15 @@ rustPlatform.buildRustPackage rec {
     sha256 = "1nrihpffr91p3ipif5k5z9vcvkwxk6qy8hp93w13s7gnwl2g93hx";
   };
 
+  patches = [
+    ./desktop-in.patch
+    # This patch removes the unused dependency 'libcroco' the from meson.build
+    ( fetchpatch {
+      url = "https://source.puri.sm/Librem5/squeekboard/commit/f473a47eb8f394ab6f36704850e7e2bfa74ce8a1.patch";
+      sha256 = "0mlp8c38s4mbza8czf4kdg86kvqw294nbpqfk9apbl92nq0a26zr";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -55,19 +64,12 @@ rustPlatform.buildRustPackage rec {
     libxkbcommon
   ];
 
-  patches = [
-    ./desktop-in.patch
-    # This patch removes the unused dependency 'libcroco' the from meson.build
-    ( fetchpatch {
-      url = "https://source.puri.sm/Librem5/squeekboard/commit/f473a47eb8f394ab6f36704850e7e2bfa74ce8a1.patch";
-      sha256 = "0mlp8c38s4mbza8czf4kdg86kvqw294nbpqfk9apbl92nq0a26zr";
-    })
-  ];
-
   cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
+  mesonFlags = [ "-Ddepdatadir=${placeholder "out"}/usr/share" ];
+
   # Don't use buildRustPackage phases, only use it for rust deps setup
   configurePhase = null;
   buildPhase = null;
@@ -79,8 +81,6 @@ rustPlatform.buildRustPackage rec {
         --replace "@bindir@" "$out/bin"
   '';
 
-  check = false;
-
   meta = with stdenv.lib; {
     description = "Squeekboard is a virtual keyboard supporting Wayland";
     homepage = "https://source.puri.sm/Librem5/squeekboard";
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 18352cef243a..95d75144827f 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -22,11 +22,9 @@
 , squeekboard
 , networkmanager
 , polkit
-, elogind
 , libsecret
 , git
 , writeText
-, makeWrapper
 , makeDesktopItem
 }:
 
@@ -39,23 +37,6 @@ let
     sha256 = "00sa48nzv15p2l4brh9ng06bzp1q8sw5v1srkz4s3kc4k42sl9vy";
   };
 
-  # The upstream desktop file in phosh repo points to a stub executable
-  oskDesktop = makeDesktopItem {
-    name = "sm.puri.OSK0";
-    type = "Application";
-    desktopName = "On-screen keyboard";
-    exec = "${squeekboard}/bin/squeekboard";
-    categories = "GNOME;Core;";
-    extraEntries = ''
-      OnlyShowIn=GNOME;
-      NoDisplay=true
-      X-GNOME-Autostart-Phase=Panel
-      X-GNOME-Provides=inputmethod
-      X-GNOME-Autostart-Notify=true
-      X-GNOME-AutoRestart=true
-    '';
-  };
-
 in stdenv.mkDerivation rec {
   pname = "phosh";
   version = "0.3.0";
@@ -79,6 +60,7 @@ in stdenv.mkDerivation rec {
     meson
     ninja
     pkgconfig
+    wrapGAppsHook
   ];
 
   buildInputs = [
@@ -89,7 +71,6 @@ in stdenv.mkDerivation rec {
     glib
     gcr
     networkmanager
-    elogind
     polkit
     gnome3.gnome-control-center
     gnome3.gnome-desktop
@@ -117,10 +98,12 @@ in stdenv.mkDerivation rec {
   '';
 
   checkPhase = ''
+    runHook preCheck
     export NO_AT_BRIDGE=1
     xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
       --config-file=${dbus.daemon}/share/dbus-1/session.conf \
       meson test --print-errorlogs
+    runHook postCheck
   '';
 
   postInstall = ''
@@ -130,8 +113,6 @@ in stdenv.mkDerivation rec {
   postFixup = ''
     mkdir -p $out/share/wayland-sessions
     ln -s $out/share/applications/sm.puri.Phosh.desktop $out/share/wayland-sessions/
-    cp -r ${oskDesktop}/share/applications/sm.puri.OSK0.desktop $out/share/applications/sm.puri.OSK0.desktop
-    cp -r $out/share/gsettings-schemas/phosh-${version}/glib-2.0/schemas $out/share/glib-2.0/
   '';
 
   passthru = {
