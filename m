From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] zoom-us: Fix segfault when opening files dialog
Date: Sat, 05 Dec 2020 14:14:23 +0000
Message-ID: <105979.patch.6fcf95efff95@nixpkgs.nixlore.dev>
In-Reply-To: <105979@nixpkgs.nixlore.dev>
References: <105979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105979/commits/6fcf95efff9530dcc3ee6dc0527d46e4561cfd22
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index efc7cee574ff..f585c7e66a12 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, mkDerivation, autoPatchelfHook, bash
-, fetchFromGitHub
+, fetchFromGitHub, wrapGAppsHook
 # Dynamic libraries
 , dbus, glib, libGL, libX11, libXfixes, libuuid, libxcb, qtbase, qtdeclarative
 , qtgraphicaleffects, qtimageformats, qtlocation, qtquickcontrols
@@ -38,7 +38,9 @@ in mkDerivation {
 
   src = srcs.${stdenv.hostPlatform.system};
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
+  # Let mkDerivation do it
+  dontWrapGApps = true;
 
   buildInputs = [
     dbus glib libGL libX11 libXfixes libuuid libxcb faac qtbase
@@ -110,10 +112,11 @@ in mkDerivation {
     # some bad array propagation. We'll do that in bash below
   ];
 
-  postFixup = ''
+  preFixup = ''
     # Zoom expects "zopen" executable (needed for web login) to be present in CWD. Or does it expect
     # everybody runs Zoom only after cd to Zoom package directory? Anyway, :facepalm:
     qtWrapperArgs+=( --run "cd ${placeholder "out"}/share/zoom-us" )
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
 
     for app in ZoomLauncher zopen zoom; do
       wrapQtApp $out/share/zoom-us/$app
