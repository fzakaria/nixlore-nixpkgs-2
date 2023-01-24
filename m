From: "AnasSaeed1" <117152551+AnasSaeed1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Tue, 24 Jan 2023 17:19:49 +0000
Message-ID: <212462.patch.04eb4cabdbbf@nixpkgs.nixlore.dev>
In-Reply-To: <212462@nixpkgs.nixlore.dev>
References: <212462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212462/commits/04eb4cabdbbf0d888999096222ce490192c1b45e
X-GitHub-Login: anas-z0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/dwl/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
index 695cca40cd68..21fce7b4ba08 100644
--- a/pkgs/applications/window-managers/dwl/default.nix
+++ b/pkgs/applications/window-managers/dwl/default.nix
@@ -10,7 +10,7 @@
 , wayland-protocols
 , wlroots_0_16
 , writeText
-, enable-xwayland ? true, xorg, libX11
+, enableXWayland ? true, xorg, libX11
 , conf ? null
 , patches ? [ ]
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     wayland
     wayland-protocols
     wlroots_0_16
-  ] ++ lib.optionals enable-xwayland [
+  ] ++ lib.optionals enableXWayland [
     libX11
     xorg.xcbutilwm
   ];
@@ -49,8 +49,11 @@ stdenv.mkDerivation rec {
   patches = totalPatches;
 
   # Last two line of config.mk enables XWayland
-  prePatch = lib.optionalString enable-xwayland ''
-    sed -i -e 13,14s/^#//g config.mk
+  prePatch = lib.optionalString enableXWayland ''
+    cat <<EOF >>config.mk
+      XWAYLAND = -DXWAYLAND
+      XLIBS = xcb xcb-icccm
+    EOF
   '';
 
   # Allow users to set an alternative config.def.h
