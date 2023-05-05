From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libshumate: Include A11Y bus in tests
Date: Fri, 05 May 2023 16:20:07 +0000
Message-ID: <230141.patch.3ff3f573140b@nixpkgs.nixlore.dev>
In-Reply-To: <230141@nixpkgs.nixlore.dev>
References: <230141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230141/commits/3ff3f573140b02b9ccdc15fce826333af5a4a246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libshumate/default.nix          | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libshumate/default.nix b/pkgs/development/libraries/libshumate/default.nix
index 810047394e30..f5d43d757b7a 100644
--- a/pkgs/development/libraries/libshumate/default.nix
+++ b/pkgs/development/libraries/libshumate/default.nix
@@ -12,10 +12,24 @@
 , sqlite
 , libsoup_3
 , gtk4
+, at-spi2-core
+, dbus
 , xvfb-run
 , gnome
 }:
 
+let
+  at-spi2-core' = at-spi2-core.overrideAttrs (attrs: {
+    mesonFlags = attrs.mesonFlags ++ [
+      # Original package looks for it on system path for closure size reasons
+      # but that is not available inside build sandbox.
+      "-Ddbus_daemon=${dbus}/bin/dbus-daemon"
+    ];
+  });
+in
+let
+  at-spi2-core = at-spi2-core';
+in
 stdenv.mkDerivation rec {
   pname = "libshumate";
   version = "1.0.3";
@@ -49,6 +63,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeCheckInputs = [
+    dbus
     xvfb-run
   ];
 
@@ -63,8 +78,13 @@ stdenv.mkDerivation rec {
 
     env \
       HOME="$TMPDIR" \
-      GTK_A11Y=none \
-      xvfb-run meson test --print-errorlogs
+      xvfb-run \
+      dbus-run-session \
+        --config-file=${dbus}/share/dbus-1/session.conf \
+        sh -c '
+          ${at-spi2-core}/libexec/at-spi-bus-launcher --launch-immediately &
+          meson test --print-errorlogs
+        '
 
     runHook postCheck
   '';
