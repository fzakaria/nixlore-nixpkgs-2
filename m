From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pure-maps: fix wrapper to include python dependencies
Date: Sat, 13 Mar 2021 15:09:13 +0000
Message-ID: <116209.patch.1a0cda55e3e7@nixpkgs.nixlore.dev>
In-Reply-To: <116209@nixpkgs.nixlore.dev>
References: <116209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116209/commits/1a0cda55e3e7ed2212af1bed033ff6c3bf4b3245
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pure-maps/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/pure-maps/default.nix b/pkgs/applications/misc/pure-maps/default.nix
index 3ee87d58c083..c4871c5dc288 100644
--- a/pkgs/applications/misc/pure-maps/default.nix
+++ b/pkgs/applications/misc/pure-maps/default.nix
@@ -1,7 +1,7 @@
 { lib, mkDerivation, fetchFromGitHub, wrapQtAppsHook
 , qmake, qttools, kirigami2, qtquickcontrols2, qtlocation, qtsensors
 , nemo-qml-plugin-dbus, mapbox-gl-qml, s2geometry
-, python3, pyotherside, python3Packages
+, python3, pyotherside
 }:
 
 mkDerivation rec {
@@ -16,12 +16,15 @@ mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ qmake python3 qttools wrapQtAppsHook ];
+  nativeBuildInputs = [
+    qmake python3 qttools wrapQtAppsHook python3.pkgs.wrapPython
+  ];
   buildInputs = [
     kirigami2 qtquickcontrols2 qtlocation qtsensors
     nemo-qml-plugin-dbus pyotherside mapbox-gl-qml s2geometry
   ];
-  propagatedBuildInputs = with python3Packages; [ gpxpy pyxdg ];
+
+  pythonPath = with python3.pkgs; [ gpxpy pyxdg ];
 
   postPatch = ''
     substituteInPlace pure-maps.pro \
@@ -32,8 +35,9 @@ mkDerivation rec {
 
   dontWrapQtApps = true;
   postInstall = ''
+    buildPythonPath "$out/share $pythonPath"
     wrapQtApp $out/bin/pure-maps \
-      --prefix PYTHONPATH : "$out/share"
+      --prefix PYTHONPATH : "$out/share:$program_PYTHONPATH"
   '';
 
   meta = with lib; {
