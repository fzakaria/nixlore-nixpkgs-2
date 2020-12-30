From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt514.qtlocation: fix build
Date: Wed, 30 Dec 2020 20:51:28 +0000
Message-ID: <107991.patch.87dd1afae834@nixpkgs.nixlore.dev>
In-Reply-To: <107991@nixpkgs.nixlore.dev>
References: <107991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107991/commits/87dd1afae834257f44426814a56d35bb9dae1842
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.14/qtlocation-fix-int32_t.patch | 12 ++++++++++++
 .../libraries/qt-5/modules/qtlocation.nix            |  6 ++++--
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.14/qtlocation-fix-int32_t.patch

diff --git a/pkgs/development/libraries/qt-5/5.14/qtlocation-fix-int32_t.patch b/pkgs/development/libraries/qt-5/5.14/qtlocation-fix-int32_t.patch
new file mode 100644
index 000000000000..8c383d91a109
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.14/qtlocation-fix-int32_t.patch
@@ -0,0 +1,12 @@
+diff --git a/src/3rdparty/mapbox-gl-native/include/mbgl/util/convert.hpp b/src/3rdparty/mapbox-gl-native/include/mbgl/util/convert.hpp
+index 02ec7fe..a71d881 100644
+--- a/src/3rdparty/mapbox-gl-native/include/mbgl/util/convert.hpp
++++ b/src/3rdparty/mapbox-gl-native/include/mbgl/util/convert.hpp
+@@ -3,6 +3,7 @@
+ #include <array>
+ #include <type_traits>
+ #include <utility>
++#include <cstdint>
+ 
+ namespace mbgl {
+ namespace util {
diff --git a/pkgs/development/libraries/qt-5/modules/qtlocation.nix b/pkgs/development/libraries/qt-5/modules/qtlocation.nix
index 0eee684a53fd..8625270eab98 100644
--- a/pkgs/development/libraries/qt-5/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtlocation.nix
@@ -1,4 +1,4 @@
-{ stdenv, qtModule, qtbase, qtmultimedia }:
+{ stdenv, lib, qtModule, qtbase, qtmultimedia }:
 
 qtModule {
   name = "qtlocation";
@@ -10,5 +10,7 @@ qtModule {
      # https://libcxx.llvm.org/docs/UsingLibcxx.html#c-17-specific-configuration-macros
      "QMAKE_CXXFLAGS+=-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR"
   ];
-
+  patches = lib.optionals (lib.versionOlder qtbase.version "5.15") [
+    ../5.14/qtlocation-fix-int32_t.patch
+  ];
 }
