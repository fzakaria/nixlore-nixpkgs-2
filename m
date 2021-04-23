From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] googleearth-pro: fix xkb keyboard
Date: Fri, 23 Apr 2021 19:38:13 +0000
Message-ID: <120449.patch.db06981716cc@nixpkgs.nixlore.dev>
In-Reply-To: <120449@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449/commits/db06981716cc0e30829b9f087961a444d9c710c4
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googleearth-pro/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index e5192c9a73e5..7a5092675041 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, glibc, libGLU, libGL, freetype, glib, libSM, libICE, libXi, libXv
 , libXrender, libXrandr, libXfixes, libXcursor, libXinerama, libXext, libX11, libXcomposite
-, libxcb, sqlite, zlib, fontconfig, dpkg, libproxy, libxml2, gst_all_1, dbus, makeWrapper }:
+, libxcb, sqlite, zlib, fontconfig, dpkg, libproxy, libxml2, gst_all_1, dbus, makeWrapper
+, xkeyboardconfig }:
 
 let
   arch =
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ dpkg makeWrapper ];
+  propagatedBuildInputs = [ xkeyboardconfig ];
 
   doInstallCheck = true;
 
@@ -97,7 +99,9 @@ stdenv.mkDerivation rec {
 
   # wayland is not supported by Qt included in binary package, so make sure it uses xcb
   fixupPhase = ''
-    wrapProgram $out/bin/googleearth-pro --set QT_QPA_PLATFORM xcb
+    wrapProgram $out/bin/googleearth-pro \
+      --set QT_QPA_PLATFORM xcb \
+      --set QT_XKB_CONFIG_ROOT "${xkeyboardconfig}/share/X11/xkb"
   '';
 
 
