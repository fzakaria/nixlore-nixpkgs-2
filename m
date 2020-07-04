From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rlite: init at 2020-03-31
Date: Sat, 04 Jul 2020 00:54:37 +0000
Message-ID: <92241.patch.ac6e02d093f5@nixpkgs.nixlore.dev>
In-Reply-To: <92241@nixpkgs.nixlore.dev>
References: <92241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92241/commits/ac6e02d093f555980e46609a242933ffa5e7a3ec
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configure-remove-hardcoded-paths.patch    |  42 +++++++
 pkgs/os-specific/linux/rlite/default.nix      |  52 +++++++++
 .../strip-hardcoded-usr-install-prefix.patch  | 107 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 203 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rlite/configure-remove-hardcoded-paths.patch
 create mode 100644 pkgs/os-specific/linux/rlite/default.nix
 create mode 100644 pkgs/os-specific/linux/rlite/strip-hardcoded-usr-install-prefix.patch

diff --git a/pkgs/os-specific/linux/rlite/configure-remove-hardcoded-paths.patch b/pkgs/os-specific/linux/rlite/configure-remove-hardcoded-paths.patch
new file mode 100644
index 000000000000..3ee1628d07fe
--- /dev/null
+++ b/pkgs/os-specific/linux/rlite/configure-remove-hardcoded-paths.patch
@@ -0,0 +1,42 @@
+---
+ configure | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/configure b/configure
+index d5688cd4..f0985ee3 100755
+--- a/configure
++++ b/configure
+@@ -398,7 +398,7 @@ if [ ${BUILD_USER} == "y" ]; then
+         # have "scan-build" available for the superuser (and the
+         # ker target is invoked on "sudo make install")
+         KER_INSTALL_DEPS=""
+-        if [ $(which scan-build) ]; then
++        if [ $(type -P scan-build) ]; then
+             CLANG_PREFIX="scan-build"
+         fi
+     fi
+@@ -444,8 +444,8 @@ ln -sf ../../common/utils.c utils.c
+ )
+ 
+ if [[ "$USE_CLANG" == "y" ]]; then
+-    export CC=/usr/bin/clang
+-    export CXX=/usr/bin/clang++
++    export CC=$(type -P clang)
++    export CXX=$(type -P clang++)
+ fi
+ 
+ if [ ${BUILD_USER} == "y" ]; then
+@@ -454,8 +454,8 @@ if [ ${BUILD_USER} == "y" ]; then
+     mkdir build || exit 255
+ 
+     if [ "$IWYU" == "y" ]; then
+-        CMAKE_EXTRA+="-DCMAKE_CXX_INCLUDE_WHAT_YOU_USE=/usr/bin/iwyu;-Xiwyu;any;-Xiwyu;iwyu;-Xiwyu;args"
+-        CMAKE_EXTRA+="-DCMAKE_C_INCLUDE_WHAT_YOU_USE=/usr/bin/iwyu;-Xiwyu;any;-Xiwyu;iwyu;-Xiwyu;args"
++        CMAKE_EXTRA+="-DCMAKE_CXX_INCLUDE_WHAT_YOU_USE=$(type -P iwyu);-Xiwyu;any;-Xiwyu;iwyu;-Xiwyu;args"
++        CMAKE_EXTRA+="-DCMAKE_C_INCLUDE_WHAT_YOU_USE=$(type -P iwyu);-Xiwyu;any;-Xiwyu;iwyu;-Xiwyu;args"
+     fi
+ 
+     (
+-- 
+2.26.2
+
diff --git a/pkgs/os-specific/linux/rlite/default.nix b/pkgs/os-specific/linux/rlite/default.nix
new file mode 100644
index 000000000000..d1646eb86a81
--- /dev/null
+++ b/pkgs/os-specific/linux/rlite/default.nix
@@ -0,0 +1,52 @@
+{ cmake
+, fetchFromGitHub
+, hostapd
+, kernel
+, kmod
+, lib
+, protobuf
+, python
+, stdenv
+, swig
+, which
+, wpa_supplicant
+, enable-python ? false
+, enable-wifi ? false
+}:
+stdenv.mkDerivation rec {
+  pname = "rlite";
+  version = "2020-03-31";
+  src = fetchFromGitHub {
+    owner = "rlite";
+    repo = pname;
+    rev = "0612ddd2423bb00225a573e78194ed7eaafc5604";
+    sha256 = "1gngcxxl792lqpwdvxqzlajgx3rgxaksxdbj55hjcr4d3qiqq905";
+  };
+
+  buildInputs = [ which cmake protobuf ]
+    ++ stdenv.lib.optionals enable-python [ python swig ]
+    ++ stdenv.lib.optionals enable-wifi [ wpa_supplicant hostapd ];
+
+  patches = [
+    ./configure-remove-hardcoded-paths.patch
+    ./strip-hardcoded-usr-install-prefix.patch
+  ];
+
+  postUnpack = "patchShebangs .";
+  configurePhase = ''
+    ./configure \
+      --prefix $out \
+      --kernbuilddir "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" \
+  '';
+  buildPhase = "make -j$NIX_BUILD_CORES";
+  installPhase = "make install";
+
+  meta = {
+    description = "A light RINA implementation";
+    homepage    = https://github.com/rlite/rlite;
+    license     = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ twey ];
+    platforms   = lib.platforms.linux;
+  };
+
+}
diff --git a/pkgs/os-specific/linux/rlite/strip-hardcoded-usr-install-prefix.patch b/pkgs/os-specific/linux/rlite/strip-hardcoded-usr-install-prefix.patch
new file mode 100644
index 000000000000..6f1cb8d17fd9
--- /dev/null
+++ b/pkgs/os-specific/linux/rlite/strip-hardcoded-usr-install-prefix.patch
@@ -0,0 +1,107 @@
+---
+ CMakeLists.txt                    | 6 +++---
+ tests/CMakeLists.txt              | 2 +-
+ user/libs/CMakeLists.txt          | 4 ++--
+ user/libs/swig/CMakeLists.txt     | 2 +-
+ user/tools/CMakeLists.txt         | 6 +++---
+ user/tools/rinacat/CMakeLists.txt | 2 +-
+ user/uipcps/CMakeLists.txt        | 2 +-
+ 7 files changed, 12 insertions(+), 12 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e581ddb4..30000006 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -44,9 +44,9 @@ endif()
+ 
+ include_directories(${INCLUDE_DIR})
+ 
+-install(FILES ${RLITE_HEADERS} DESTINATION usr/include/rlite)
+-install(FILES include/rina/cdap.hpp DESTINATION usr/include/rina)
+-install(FILES "include/rina/api.h" DESTINATION usr/include/rina)
++install(FILES ${RLITE_HEADERS} DESTINATION include/rlite)
++install(FILES include/rina/cdap.hpp DESTINATION include/rina)
++install(FILES "include/rina/api.h" DESTINATION include/rina)
+ file(GLOB BASH_COMPLETION_FILES "scripts/bash_completion/*")
+ install(FILES ${BASH_COMPLETION_FILES} DESTINATION etc/bash_completion.d)
+ 
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 72b52bba..08df9607 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -1 +1 @@
+-install(PROGRAMS rlite-rand-clients DESTINATION usr/bin)
++install(PROGRAMS rlite-rand-clients DESTINATION bin)
+diff --git a/user/libs/CMakeLists.txt b/user/libs/CMakeLists.txt
+index 1bcd0f05..bb53a952 100644
+--- a/user/libs/CMakeLists.txt
++++ b/user/libs/CMakeLists.txt
+@@ -23,8 +23,8 @@ target_link_libraries(cdap-test cdap pthread)
+ target_link_libraries(raft-test rlite-raft)
+ 
+ # Installation directives
+-install(TARGETS rina-api cdap rlite-conf DESTINATION usr/lib)
+-install(FILES ${CMAKE_CURRENT_BINARY_DIR}/CDAP.pb.h DESTINATION usr/include/rlite)
++install(TARGETS rina-api cdap rlite-conf DESTINATION lib)
++install(FILES ${CMAKE_CURRENT_BINARY_DIR}/CDAP.pb.h DESTINATION include/rlite)
+ 
+ add_test(NAME raft COMMAND raft-test)
+ add_test(NAME cdap COMMAND cdap-test)
+diff --git a/user/libs/swig/CMakeLists.txt b/user/libs/swig/CMakeLists.txt
+index c77c9248..8b547653 100644
+--- a/user/libs/swig/CMakeLists.txt
++++ b/user/libs/swig/CMakeLists.txt
+@@ -46,7 +46,7 @@ elseif (WITH_SWIG)
+     get_filename_component(_ABS_PYTHON_MODULE_PATH ${_ABS_PYTHON_MODULE_PATH} ABSOLUTE)
+     file(RELATIVE_PATH _REL_PYTHON_MODULE_PATH ${CMAKE_INSTALL_PREFIX} ${_ABS_PYTHON_MODULE_PATH})
+     set(PYTHON_MODULE_PATH ${_REL_PYTHON_MODULE_PATH})
+-    string(REGEX REPLACE "^lib" "usr/lib" PYTHON_MODULE_PATH ${PYTHON_MODULE_PATH})
++    string(REGEX REPLACE "^lib" "lib" PYTHON_MODULE_PATH ${PYTHON_MODULE_PATH})
+     message("PYTHON_MODULE_PATH = ${PYTHON_MODULE_PATH}")
+ 
+     install(FILES ${CMAKE_CURRENT_BINARY_DIR}/${SWIG_MODULE_rina_REAL_NAME}.so DESTINATION ${PYTHON_MODULE_PATH})
+diff --git a/user/tools/CMakeLists.txt b/user/tools/CMakeLists.txt
+index d22de828..74ec2954 100644
+--- a/user/tools/CMakeLists.txt
++++ b/user/tools/CMakeLists.txt
+@@ -28,11 +28,11 @@ target_link_libraries(iporinad rina-api cdap fdfwd ${CMAKE_THREAD_LIBS_INIT})
+ target_link_libraries(test-wifi rina-api rlite-wifi)
+ 
+  # Installation directives
+-install(TARGETS rinaperf rlite-ctl rina-gw rina-echo-async iporinad DESTINATION usr/bin)
++install(TARGETS rinaperf rlite-ctl rina-gw rina-echo-async iporinad DESTINATION bin)
+ if (MAC2IFNAME)
+-install(TARGETS mac2ifname DESTINATION usr/bin)
++install(TARGETS mac2ifname DESTINATION bin)
+ endif()
+ install(FILES rina-gw.conf iporinad.conf initscript DESTINATION etc/rina)
+-install(PROGRAMS inet-toy rina-toy rlite-node-config DESTINATION usr/bin)
++install(PROGRAMS inet-toy rina-toy rlite-node-config DESTINATION bin)
+ 
+ add_subdirectory(rinacat)
+diff --git a/user/tools/rinacat/CMakeLists.txt b/user/tools/rinacat/CMakeLists.txt
+index 94d36209..0defb94b 100644
+--- a/user/tools/rinacat/CMakeLists.txt
++++ b/user/tools/rinacat/CMakeLists.txt
+@@ -3,4 +3,4 @@ add_executable(rinacat rinacat.c)
+ target_link_libraries(rinacat rina-api)
+ 
+  # Installation directives
+-install(TARGETS rinacat DESTINATION usr/bin)
++install(TARGETS rinacat DESTINATION bin)
+diff --git a/user/uipcps/CMakeLists.txt b/user/uipcps/CMakeLists.txt
+index e58726f6..6c0effff 100644
+--- a/user/uipcps/CMakeLists.txt
++++ b/user/uipcps/CMakeLists.txt
+@@ -20,7 +20,7 @@ add_executable(rlite-uipcps uipcp-container.c uipcp-unix.c uipcp-shim-tcp4.c uip
+ target_link_libraries(rlite-uipcps rina-api rlite-conf uipcp-normal rlite-wifi)
+ 
+ # Installation directives
+-install(TARGETS rlite-uipcps DESTINATION usr/bin)
++install(TARGETS rlite-uipcps DESTINATION bin)
+ install(FILES shim-tcp4-dir DESTINATION etc/rina)
+ 
+ # Tests
+-- 
+2.26.2
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca55821a01eb..69bab017f09e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22419,6 +22419,8 @@ with pkgs;
 
   ristate = callPackage ../tools/misc/ristate { };
 
+  rlite = callPackage ../os-specific/linux/rlite { };
+
   roccat-tools = callPackage ../os-specific/linux/roccat-tools { };
 
   rtsp-simple-server = callPackage ../servers/rtsp-simple-server { };
