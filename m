From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] qt5.qtbase: combineWrappersInfo
Date: Fri, 05 Nov 2021 09:15:22 +0000
Message-ID: <144722.patch.0c4a84c74b28@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/0c4a84c74b28203c258472c1615c6ef901ca3d7d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/modules/qtbase.nix            | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 4d14a77de93c..224265ea5795 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -35,6 +35,9 @@ let
   compareVersion = v: builtins.compareVersions version v;
   qmakeCacheName = if compareVersion "5.12.4" < 0 then ".qmake.cache" else ".qmake.stash";
   debugSymbols = debug || developerBuild;
+  qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
+  qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
+  qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
 in
 
 stdenv.mkDerivation {
@@ -137,12 +140,15 @@ stdenv.mkDerivation {
     ''
   );
 
-  qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
-  qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
-  qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
-
+  inherit qtPluginPrefix qtQmlPrefix qtDocPrefix;
   setOutputFlags = false;
-  preConfigure = ''
+
+  preConfigure = makeWrapperAuto.combineWrappersInfo {
+    envInfo = {
+      QT_PLUGIN_PATH = "@bin@/${qtPluginPrefix}";
+      QML2_IMPORT_PATH = "@bin@/${qtQmlPrefix}";
+    };
+  } + ''
     export LD_LIBRARY_PATH="$PWD/lib:$PWD/plugins/platforms''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
     ${lib.optionalString (compareVersion "5.9.0" < 0) ''
     # We need to set LD to CXX or otherwise we get nasty compile errors
