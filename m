From: "Ivan Shapovalov" <intelfx@intelfx.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt514.qt5.qtwebengine: fix build on GCC with a kludge
Date: Sun, 27 Nov 2022 17:12:37 +0000
Message-ID: <203299.patch.b94aef506faa@nixpkgs.nixlore.dev>
In-Reply-To: <203299@nixpkgs.nixlore.dev>
References: <203299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203299/commits/b94aef506faab1f12a38dd82d4c61de2cc3beb51
X-GitHub-Login: intelfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass gcc-unwrapped to buildInputs to fix a QtWebEngineProcess link
failure where the compiler is unable to link libx265 to libstdc++.
---
 .../libraries/qt-5/modules/qtwebengine.nix    | 44 +++++++++++--------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index d337b030ab8f..33ae8ea4057d 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -1,6 +1,7 @@
 { qtModule
 , qtdeclarative, qtquickcontrols, qtlocation, qtwebchannel
 
+, gcc-unwrapped
 , bison, flex, git, gperf, ninja, pkg-config, python, which
 , nodejs, qtbase, perl
 
@@ -203,25 +204,30 @@ qtModule {
     libunwind
   ];
 
-  buildInputs = lib.optionals stdenv.isDarwin [
-    cups
-    sandbox
-
-    # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
-    # to get some information about the host platform.
-    (writeScriptBin "sw_vers" ''
-      #!${stdenv.shell}
-
-      while [ $# -gt 0 ]; do
-        case "$1" in
-          -buildVersion) echo "17E199";;
-        *) break ;;
-
-        esac
-        shift
-      done
-    '')
-  ];
+  buildInputs =
+    # FIXME: requires gcc-unwrapped in buildInputs, otherwise fails to link QtWebEngineProcess:
+    # /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: /nix/store/6l2f5avj9fcgmfx45q4zg5dnbxd44nbr-x265-3.5/lib/libx265.so.199: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
+    # FIXME: needs proper fixing, but not in time for 22.11
+    lib.optional stdenv.cc.isGNU gcc-unwrapped
+    ++ lib.optionals stdenv.isDarwin [
+      cups
+      sandbox
+
+      # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
+      # to get some information about the host platform.
+      (writeScriptBin "sw_vers" ''
+        #!${stdenv.shell}
+
+        while [ $# -gt 0 ]; do
+          case "$1" in
+            -buildVersion) echo "17E199";;
+          *) break ;;
+
+          esac
+          shift
+        done
+      '')
+    ];
 
   dontUseNinjaBuild = true;
   dontUseNinjaInstall = true;
