From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plex-mpv-shim: add mpv-shim-default-shaders
Date: Sat, 13 May 2023 00:47:09 +0000
Message-ID: <231563.patch.ca89dec4c365@nixpkgs.nixlore.dev>
In-Reply-To: <231563@nixpkgs.nixlore.dev>
References: <231563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231563/commits/ca89dec4c365133448c82a81bddc7c984a3ace79
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-mpv-shim/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index 3fb6c2486bf4..00651deababc 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -1,5 +1,5 @@
-{ lib, buildPythonApplication, fetchFromGitHub, mpv, requests, python-mpv-jsonipc, pystray, tkinter
-, wrapGAppsHook, gobject-introspection }:
+{ lib, buildPythonApplication, fetchFromGitHub, python, mpv, requests, python-mpv-jsonipc, pystray, tkinter
+, wrapGAppsHook, gobject-introspection, mpv-shim-default-shaders }:
 
 buildPythonApplication rec {
   pname = "plex-mpv-shim";
@@ -25,6 +25,11 @@ buildPythonApplication rec {
   '';
   dontWrapGApps = true;
 
+  postInstall = ''
+    # put link to shaders where upstream package expects them
+    ln -s ${mpv-shim-default-shaders}/share/mpv-shim-default-shaders $out/${python.sitePackages}/plex_mpv_shim/default_shader_pack
+  '';
+
   # does not contain tests
   doCheck = false;
 
@@ -33,5 +38,6 @@ buildPythonApplication rec {
     description = "Allows casting of videos to MPV via the Plex mobile and web app";
     maintainers = with maintainers; [ devusb ];
     license = licenses.mit;
+    platforms = platforms.linux;
   };
 }
