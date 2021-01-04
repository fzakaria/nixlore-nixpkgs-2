From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] lomiri.qmenumodel: init at unstable 2018-07-27
Date: Mon, 04 Jan 2021 02:49:28 +0000
Message-ID: <108366.patch.7695f80fa588@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/7695f80fa588476e209432d4de5d6fc844872edd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../0001-Fix_CMake_Qt5_in_tests.patch         | 68 +++++++++++++++++++
 pkgs/desktops/lomiri/qmenumodel/default.nix   | 29 ++++++++
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/qmenumodel/0001-Fix_CMake_Qt5_in_tests.patch
 create mode 100644 pkgs/desktops/lomiri/qmenumodel/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index c826cbefadd3..3f61ce3b1133 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -8,5 +8,6 @@ let
     unity-api = callPackage ./unity-api { };
     geonames = callPackage ./geonames { };
     dbus-test-runner = callPackage ./dbus-test-runner{ };
+    qmenumodel = callPackage ./qmenumodel { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/qmenumodel/0001-Fix_CMake_Qt5_in_tests.patch b/pkgs/desktops/lomiri/qmenumodel/0001-Fix_CMake_Qt5_in_tests.patch
new file mode 100644
index 000000000000..a3df873df356
--- /dev/null
+++ b/pkgs/desktops/lomiri/qmenumodel/0001-Fix_CMake_Qt5_in_tests.patch
@@ -0,0 +1,68 @@
+From e67dde2fe33650b5c3252f2bcb0b20273ccf004f Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Sun, 3 Jan 2021 17:28:43 +0100
+Subject: [PATCH] Fix CMake Qt5 in tests
+
+---
+ tests/client/CMakeLists.txt | 12 ++++++++++--
+ tests/script/CMakeLists.txt |  7 +++++--
+ 2 files changed, 15 insertions(+), 4 deletions(-)
+
+diff --git a/tests/client/CMakeLists.txt b/tests/client/CMakeLists.txt
+index ed2f1aa..5a05c78 100644
+--- a/tests/client/CMakeLists.txt
++++ b/tests/client/CMakeLists.txt
+@@ -1,11 +1,17 @@
+ macro(declare_test testname)
+     add_executable(${testname} ${testname}.cpp)
+-    qt5_use_modules(${testname} Core DBus Widgets Test Qml Quick)
++    find_package(Qt5Core REQUIRED)
++    find_package(Qt5DBus REQUIRED)
++    find_package(Qt5Widgets REQUIRED)
++    find_package(Qt5Test REQUIRED)
++    find_package(Qt5Qml REQUIRED)
++    find_package(Qt5Quick REQUIRED)
+     target_link_libraries(${testname}
+                           qmenumodel
+                           dbusmenuscript
+                           ${GLIB_LDFLAGS}
+                           ${GIO_LDFLAGS}
++                          Qt5::Core Qt5::DBus Qt5::Widgets Qt5::Test Qt5::Qml Qt5::Quick
+     )
+ 
+     if(TEST_XML_OUTPUT)
+@@ -27,11 +33,13 @@ endmacro(declare_test testname)
+ 
+ macro(declare_simple_test testname)
+     add_executable(${testname} ${testname}.cpp)
+-    qt5_use_modules(${testname} Core Test)
++    find_package(Qt5Core REQUIRED)
++    find_package(Qt5Test REQUIRED)
+     target_link_libraries(${testname}
+                           qmenumodel
+                           ${GLIB_LDFLAGS}
+                           ${GIO_LDFLAGS}
++                          Qt5::Core Qt5::Test
+     )
+ 
+     add_test(${testname}
+diff --git a/tests/script/CMakeLists.txt b/tests/script/CMakeLists.txt
+index afa073b..22ea04c 100644
+--- a/tests/script/CMakeLists.txt
++++ b/tests/script/CMakeLists.txt
+@@ -2,7 +2,10 @@ project(dbusmenuscript)
+ 
+ add_library(dbusmenuscript STATIC dbusmenuscript.cpp)
+ 
+-set_target_properties(dbusmenuscript PROPERTIES COMPILE_FLAGS -fPIC)
++find_package(Qt5Core REQUIRED)
++find_package(Qt5DBus REQUIRED)
++find_package(Qt5Test REQUIRED)
++target_link_libraries(dbusmenuscript Qt5::Core Qt5::DBus Qt5::Test)
+ 
+-qt5_use_modules(dbusmenuscript Core DBus Test)
++set_target_properties(dbusmenuscript PROPERTIES COMPILE_FLAGS -fPIC)
+ 
+-- 
+2.29.2
+
diff --git a/pkgs/desktops/lomiri/qmenumodel/default.nix b/pkgs/desktops/lomiri/qmenumodel/default.nix
new file mode 100644
index 000000000000..05b37eb6d555
--- /dev/null
+++ b/pkgs/desktops/lomiri/qmenumodel/default.nix
@@ -0,0 +1,29 @@
+{ mkDerivation, fetchFromGitHub
+, cmake, cmake-extras, pkg-config, dbus-test-runner
+, qtbase, qtdeclarative, qtquickcontrols2
+}:
+
+mkDerivation rec {
+  pname = "qmenumodel-unstable";
+  version = "2018-07-27";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "qmenumodel";
+    # branch to follow should be "xenial_-_qt-5-12" (I think?), but required commit is only in master
+    rev = "30e3dc541966abfd2ac1436caec7cd4bebdf996e";
+    sha256 = "1zzsh3k9g4z7l3043rr2cnlmvd854n2cafhm6gz4a8lj2jwn0kwg";
+  };
+
+  patches = [ ./0001-Fix_CMake_Qt5_in_tests.patch ];
+
+  postPatch = ''
+    substituteInPlace libqmenumodel/src/qmenumodel.pc.in \
+      --replace '@CMAKE_INSTALL_LIBDIR@' 'lib' \
+      --replace '@CMAKE_INSTALL_INCLUDEDIR@' 'include'
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras dbus-test-runner ];
+
+  buildInputs = [ qtbase qtdeclarative qtquickcontrols2 ];
+}
