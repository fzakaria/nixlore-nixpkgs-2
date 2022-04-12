From: "Clemens Lutz" <lutzcle@cml.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser-bundle-bin: Wayland support
Date: Tue, 12 Apr 2022 22:59:31 +0000
Message-ID: <168421.patch.2566ac1dad25@nixpkgs.nixlore.dev>
In-Reply-To: <168421@nixpkgs.nixlore.dev>
References: <168421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168421/commits/2566ac1dad25ddf6d473ed8d5e6547016c9bff39
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tor-browser-bundle-bin/default.nix         | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 12ff0aa75ec4..a76d64745a3d 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -332,6 +332,17 @@ stdenv.mkDerivation rec {
       echo "user_pref(\"extensions.torlauncher.tordatadir_path\", \"\$HOME/TorBrowser/Data/Tor\");"
     } >> "\$HOME/TorBrowser/Data/Browser/profile.default/prefs.js"
 
+    # Wayland
+    if [ "\$XDG_SESSION_TYPE" == "wayland" ]; then
+      MOZ_ENABLE_WAYLAND=1
+      WAYLAND_DISPLAY="\$WAYLAND_DISPLAY"
+      XDG_RUNTIME_DIR="\$XDG_RUNTIME_DIR"
+    else
+      MOZ_ENABLE_WAYLAND=
+      WAYLAND_DISPLAY=
+      XDG_RUNTIME_DIR=
+    fi
+
     # Lift-off
     #
     # XAUTHORITY and DISPLAY are required for TBB to work at all.
@@ -366,6 +377,10 @@ stdenv.mkDerivation rec {
       PULSE_SERVER="\''${PULSE_SERVER:-}" \
       PULSE_COOKIE="\''${PULSE_COOKIE:-}" \
       \
+      MOZ_ENABLE_WAYLAND=\$MOZ_ENABLE_WAYLAND \
+      WAYLAND_DISPLAY="\$WAYLAND_DISPLAY" \
+      XDG_RUNTIME_DIR="\$XDG_RUNTIME_DIR" \
+      \
       APULSE_PLAYBACK_DEVICE="\''${APULSE_PLAYBACK_DEVICE:-plug:dmix}" \
       \
       TOR_SKIP_LAUNCH="\''${TOR_SKIP_LAUNCH:-}" \
@@ -404,7 +419,8 @@ stdenv.mkDerivation rec {
     LD_LIBRARY_PATH=$libPath $TBB_IN_STORE/TorBrowser/Tor/tor --version >/dev/null
 
     echo "Checking tor-browser wrapper ..."
-    DISPLAY="" XAUTHORITY="" DBUS_SESSION_BUS_ADDRESS="" TBB_HOME=$(mktemp -d) \
+    DISPLAY="" MOZ_ENABLE_WAYLAND="" WAYLAND_DISPLAY="" XAUTHORITY="" XDG_RUNTIME_DIR="" XDG_SESSION_TYPE="" \
+      DBUS_SESSION_BUS_ADDRESS="" TBB_HOME=$(mktemp -d) \
       $out/bin/tor-browser --version >/dev/null
   '';
 
