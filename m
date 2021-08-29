From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/37] qtbase: fix static plugin installs
Date: Sun, 29 Aug 2021 18:00:01 +0000
Message-ID: <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/5878ee7ef67e76e94f4b8c33eb486fa5ab4f3497
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qtbase-fix-static-build.patch               | 17 +++++++++++++----
 .../libraries/qt-5/modules/qtbase.nix           | 12 ++++++++++--
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/qtbase-fix-static-build.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/qtbase-fix-static-build.patch
index 7cc2b96279ee..44248bf9423e 100644
--- a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/qtbase-fix-static-build.patch
+++ b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/qtbase-fix-static-build.patch
@@ -1,6 +1,15 @@
 diff --color -ur a/src/corelib/configure.json b/src/corelib/configure.json
 --- a/src/corelib/configure.json	2020-10-27 09:02:11.000000000 +0100
-+++ b/src/corelib/configure.json	2021-09-01 12:38:32.310356819 +0200
++++ b/src/corelib/configure.json	2021-09-03 20:03:11.321616009 +0200
+@@ -114,7 +114,7 @@
+                     "condition": "config.win32 && !features.shared"
+                 },
+                 { "libs": "-licuin -licuuc -licudt", "condition": "config.win32 && features.shared" },
+-                { "libs": "-licui18n -licuuc -licudata", "condition": "!config.win32" }
++                { "libs": "-licui18n -licuuc -licudata -lc++ -lc++abi", "condition": "!config.win32" }
+             ],
+             "use": [
+                 { "lib": "libdl", "condition": "features.dlopen" }
 @@ -155,7 +155,7 @@
              "headers": [ "atomic", "cstdint" ],
              "sources": [
@@ -12,7 +21,7 @@ diff --color -ur a/src/corelib/configure.json b/src/corelib/configure.json
          "librt": {
 diff --color -ur a/src/gui/configure.json b/src/gui/configure.json
 --- a/src/gui/configure.json	2020-10-27 09:02:11.000000000 +0100
-+++ b/src/gui/configure.json	2021-09-01 12:38:32.311356857 +0200
++++ b/src/gui/configure.json	2021-09-03 20:02:40.542485289 +0200
 @@ -303,7 +303,7 @@
              },
              "headers": "harfbuzz/hb.h",
@@ -44,7 +53,7 @@ diff --color -ur a/src/gui/configure.json b/src/gui/configure.json
          "xcb_icccm": {
 diff --color -ur a/src/plugins/sqldrivers/configure.json b/src/plugins/sqldrivers/configure.json
 --- a/src/plugins/sqldrivers/configure.json	2020-10-27 09:02:11.000000000 +0100
-+++ b/src/plugins/sqldrivers/configure.json	2021-09-01 13:50:06.943343623 +0200
++++ b/src/plugins/sqldrivers/configure.json	2021-09-03 20:02:40.543485293 +0200
 @@ -71,7 +71,7 @@
                  { "type": "mysqlConfig", "query": "--libs", "cleanlibs": true },
                  { "type": "mysqlConfig", "query": "--libs_r", "cleanlibs": false },
@@ -65,7 +74,7 @@ diff --color -ur a/src/plugins/sqldrivers/configure.json b/src/plugins/sqldriver
          "tds": {
 diff --color -ur a/src/printsupport/configure.json b/src/printsupport/configure.json
 --- a/src/printsupport/configure.json	2020-10-27 09:02:11.000000000 +0100
-+++ b/src/printsupport/configure.json	2021-09-01 12:38:32.313356933 +0200
++++ b/src/printsupport/configure.json	2021-09-03 20:02:40.544485297 +0200
 @@ -21,7 +21,7 @@
              },
              "headers": "cups/cups.h",
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 4f0aa167f258..3c2eb73ca00b 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -416,7 +416,7 @@ stage1 = llvmPackages_10.stdenv.mkDerivation ({
 # for the static build and considering the build time
 # it's just easier to separate the build from the fixup
 # and do/tweak it in a second/final stage.
-in stdenv.mkDerivation {
+in if (!stdenv.hostPlatform.isStatic) then stage1 else (stdenv.mkDerivation {
   pname = "qtbase-final";
   inherit version;
 
@@ -458,5 +458,13 @@ in stdenv.mkDerivation {
     moveToOutput bin "$dev"
 
     chmod -R 0555 "$dev/bin"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    sed -i '/pritarget.path/a pritarget.path = \$\$NIX_OUTPUT_PLUGIN\/mkspecs\/modules' "$dev/mkspecs/features/qt_plugin.prf"
+    sed -i '/pritarget.path = \//d' "$dev/mkspecs/features/qt_plugin.prf"
+    sed -i "s!plug_path = /.*!plug_path = $bin/lib/qt-5.15.2/plugins!g" "$dev/mkspecs/features/qt.prf"
   '';
-}
+})
