From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] update hash
Date: Thu, 23 Sep 2021 16:38:42 +0000
Message-ID: <139193.patch.89122fec8b3d@nixpkgs.nixlore.dev>
In-Reply-To: <139193@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193/commits/89122fec8b3d85fec11b660a5705857b7509f326
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GRBurst <GRBurst@protonmail.com>
---
 pkgs/games/runescape3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
index b1ce780c49e8..89bd538c3d1e 100644
--- a/pkgs/games/runescape3/default.nix
+++ b/pkgs/games/runescape3/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
+{ stdenv, lib, buildFHSUserEnv, dpkg, glibc, gcc-unwrapped, autoPatchelfHook, fetchurl, wrapGAppsHook
   , xlibs, gnome2, xorg
   , libSM, libXxf86vm, libX11, glib, pango, gdk_pixbuf, cairo, gtk2-x11, zlib, libcap_progs, openssl, openssl_1_0_2
   , libpulseaudio
@@ -14,7 +14,7 @@ let
 
   src = fetchurl {
     url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
-    sha256 = "01v37mjpx55zcbm87v90k4vfc6vdgsr5jyj6xf6cpim4q47wy97c";
+    sha256 = "0r5v1pwh0aas31b1d3pkrc8lqmqz9b4fml2b4kxmg5xzp677h271";
   };
 
   runescape = stdenv.mkDerivation {
@@ -88,11 +88,11 @@ let
     '';
 
 
-    meta = with stdenv.lib; {
+    meta = with lib; {
       description = "Launcher for RuneScape 3, the current main RuneScape";
       homepage = "https://www.runescape.com/";
       license = licenses.unfree;
-      maintainers = with stdenv.lib.maintainers; [ grburst ];
+      maintainers = with lib.maintainers; [ grburst ];
       platforms = [ "x86_64-linux" ];
     };
   };
