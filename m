From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtksourceview5: Include A11Y bus in tests
Date: Fri, 05 May 2023 16:20:06 +0000
Message-ID: <230141.patch.f18a5d7c3779@nixpkgs.nixlore.dev>
In-Reply-To: <230141@nixpkgs.nixlore.dev>
References: <230141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230141/commits/f18a5d7c3779d45933a2bc7e264adccf42f07968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gtksourceview/5.x.nix           | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
index ae0a640234cb..d19c1e839ba8 100644
--- a/pkgs/development/libraries/gtksourceview/5.x.nix
+++ b/pkgs/development/libraries/gtksourceview/5.x.nix
@@ -16,12 +16,25 @@
 , gettext
 , gnome
 , gobject-introspection
+, at-spi2-core
 , dbus
 , xvfb-run
 , shared-mime-info
 , testers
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
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtksourceview";
   version = "5.8.0";
@@ -85,10 +98,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     env \
       XDG_DATA_DIRS="$XDG_DATA_DIRS:${shared-mime-info}/share" \
-      GTK_A11Y=none \
       xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
         --config-file=${dbus}/share/dbus-1/session.conf \
-        meson test --no-rebuild --print-errorlogs
+        sh -c '
+          ${at-spi2-core}/libexec/at-spi-bus-launcher --launch-immediately &
+          meson test --no-rebuild --print-errorlogs
+        '
 
     runHook postCheck
   '';
