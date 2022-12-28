From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] WIP: Make curaengine build. Lots of commented-out stuff, and small curaengine source patch
Date: Wed, 28 Dec 2022 16:18:45 +0000
Message-ID: <208124.patch.ce3168c198eb@nixpkgs.nixlore.dev>
In-Reply-To: <208124@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124/commits/ce3168c198eb8cc500db994b82a0216d481386df
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cura/default.nix       | 12 ++-
 .../misc/curaengine/cmake/FindClipper.cmake   | 60 ++++++++++++++
 .../misc/curaengine/cmake/FindStb.cmake       | 26 ++++++
 pkgs/applications/misc/curaengine/default.nix | 80 ++++++++++++++++---
 4 files changed, 167 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/misc/curaengine/cmake/FindClipper.cmake
 create mode 100644 pkgs/applications/misc/curaengine/cmake/FindStb.cmake

diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index 9305f6579724..ad20801571cd 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -29,6 +29,12 @@ mkDerivation rec {
   cmakeFlags = [
     "-DURANIUM_DIR=${python3.pkgs.uranium.src}"
     "-DCURA_VERSION=${version}"
+    # The upstream code checks for an exact python version and errors out
+    # if we don't have that and do not pass `Python_VERSION` explicitly.
+    "-DPython_VERSION=${python3.pythonVersion}"
+    # Set install location to not be the global Python install dir
+    # (which is read-only in the nix store); see:
+    "-DPython_SITELIB_LOCAL=${placeholder "out"}/${python3.sitePackages}"
   ];
 
   makeWrapperArgs = [
@@ -52,7 +58,11 @@ mkDerivation rec {
 
   postFixup = ''
     wrapPythonPrograms
-    wrapQtApp $out/bin/cura
+
+    # find $out/bin
+    # exit 1
+
+    wrapQtApp $out/bin/cura_app.py
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/curaengine/cmake/FindClipper.cmake b/pkgs/applications/misc/curaengine/cmake/FindClipper.cmake
new file mode 100644
index 000000000000..d1f5f224403a
--- /dev/null
+++ b/pkgs/applications/misc/curaengine/cmake/FindClipper.cmake
@@ -0,0 +1,60 @@
+# Find Clipper library (http://www.angusj.com/delphi/clipper.php).
+# The following variables are set
+#
+# CLIPPER_FOUND
+# CLIPPER_INCLUDE_DIRS
+# CLIPPER_LIBRARIES
+#
+# It searches the environment variable $CLIPPER_PATH automatically.
+
+unset(CLIPPER_FOUND CACHE)
+unset(CLIPPER_INCLUDE_DIRS CACHE)
+unset(CLIPPER_LIBRARIES CACHE)
+unset(CLIPPER_LIBRARIES_RELEASE CACHE)
+unset(CLIPPER_LIBRARIES_DEBUG CACHE)
+
+if(CMAKE_BUILD_TYPE MATCHES "(Debug|DEBUG|debug)")
+    set(CLIPPER_BUILD_TYPE DEBUG)
+else()
+    set(CLIPPER_BUILD_TYPE RELEASE)
+endif()
+
+FIND_PATH(CLIPPER_INCLUDE_DIRS clipper.hpp
+    PATH_SUFFIXES polyclipping 
+    PATHS include/polyclipping ENV CLIPPER_PATH
+    )
+
+set(_deb_postfix "d")
+
+FIND_LIBRARY(CLIPPER_LIBRARIES_RELEASE polyclipping)
+FIND_LIBRARY(CLIPPER_LIBRARIES_DEBUG polyclipping${_deb_postfix})
+
+if(CLIPPER_LIBRARIES_${CLIPPER_BUILD_TYPE})
+    set(CLIPPER_LIBRARIES "${CLIPPER_LIBRARIES_${CLIPPER_BUILD_TYPE}}")
+else()
+    set(CLIPPER_LIBRARIES "${CLIPPER_LIBRARIES_RELEASE}")
+endif()
+
+include(FindPackageHandleStandardArgs)
+FIND_PACKAGE_HANDLE_STANDARD_ARGS(Clipper
+    "Clipper library cannot be found.  Consider set CLIPPER_PATH environment variable"
+    CLIPPER_INCLUDE_DIRS
+    CLIPPER_LIBRARIES)
+
+MARK_AS_ADVANCED(
+    CLIPPER_INCLUDE_DIRS
+    CLIPPER_LIBRARIES)
+
+if(CLIPPER_FOUND)
+    add_library(Clipper::Clipper UNKNOWN IMPORTED)
+    set_target_properties(Clipper::Clipper PROPERTIES IMPORTED_LOCATION ${CLIPPER_LIBRARIES})
+    set_target_properties(Clipper::Clipper PROPERTIES INTERFACE_INCLUDE_DIRECTORIES ${CLIPPER_INCLUDE_DIRS})
+    if(CLIPPER_LIBRARIES_RELEASE AND CLIPPER_LIBRARIES_DEBUG)
+        set_target_properties(Clipper::Clipper PROPERTIES
+            IMPORTED_LOCATION_DEBUG          ${CLIPPER_LIBRARIES_DEBUG}
+            IMPORTED_LOCATION_RELWITHDEBINFO ${CLIPPER_LIBRARIES_RELEASE}
+            IMPORTED_LOCATION_RELEASE        ${CLIPPER_LIBRARIES_RELEASE}
+            IMPORTED_LOCATION_MINSIZEREL     ${CLIPPER_LIBRARIES_RELEASE}
+        )
+    endif()
+endif()
diff --git a/pkgs/applications/misc/curaengine/cmake/FindStb.cmake b/pkgs/applications/misc/curaengine/cmake/FindStb.cmake
new file mode 100644
index 000000000000..788b51402a8b
--- /dev/null
+++ b/pkgs/applications/misc/curaengine/cmake/FindStb.cmake
@@ -0,0 +1,26 @@
+##  Finds the Stb utility library on your computer.
+#
+#   This script exports the following parameters for use if you find the Stb
+#   package:
+#   - Stb_FOUND: Whether Stb has been found on your computer.
+#   - Stb_INCLUDE_DIRS: The directory where the header files of Stb are located.
+
+find_package(PkgConfig QUIET)
+pkg_check_modules(PC_Stb QUIET Stb)
+
+find_path(Stb_INCLUDE_DIRS stb_image_resize.h #Search for something that is a little less prone to false positives than just stb.h.
+    HINTS ${PC_Stb_INCLUDEDIR} ${PC_Stb_INCLUDE_DIRS}
+    PATHS "$ENV{PROGRAMFILES}" "$ENV{PROGRAMW6432}" "/usr/include"
+    PATH_SUFFIXES include/stb stb include
+)
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(Stb DEFAULT_MSG Stb_INCLUDE_DIRS)
+
+mark_as_advanced(Stb_INCLUDE_DIRS)
+
+if(Stb_FOUND)
+    message(STATUS "Found Stb installation at: ${Stb_INCLUDE_DIRS}")
+    add_library(Stb::Stb INTERFACE IMPORTED)
+    set_target_properties(Stb::Stb PROPERTIES INTERFACE_INCLUDE_DIRECTORIES ${Stb_INCLUDE_DIRS})
+endif()
diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index 360fbc863e71..c031196e0396 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -1,40 +1,100 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchurl
+, runCommand
 , cmake
 
 # Dependencies
+, boost178
 , clipper
 , libarcus
 , protobuf
 , rapidjson
 , stb
 }:
+let
+  # curaengine maintained its own `Findstb.cmake` in the past,
+  # but it was remove as part of their switch to `conan` in
+  #   https://github.com/Ultimaker/CuraEngine/commit/9f46b87fc9c85bfa46a678927f076644f6102e94
+  # We revive it here from the parent commit since it's unclear
+  # how nixpkgs's cmake should find it otherwise.
+  FindStbCmake = ./cmake/FindStb.cmake;
+  # FindStbCmake = fetchurl {
+  #   url = "https://raw.githubusercontent.com/Ultimaker/CuraEngine/ddbc941b28f1ec9442384185923e9e4f300461f2/cmake/Findstb.cmake";
+  #   sha256 = "176fhfp05khb7bl3zsk0msk18lx9fasxkd8vzlvxaxnfnw7g6r0k";
+  # };
+  FindStbCmakeDarknetROS = fetchurl {
+    url = "https://raw.githubusercontent.com/dustism/darknet_ros/20bdb7e83b42bf8f86595970cedc43928bf9028c/darknet_ros/cmake/Modules/FindStb.cmake";
+    sha256 = "0r6pfch73mrjzjj8063j59pkski6qaci100qv6lplf2iyyj78dd9";
+  };
+
+  FindClipperCmake = fetchurl {
+    url = "https://raw.githubusercontent.com/tamasmeszaros/libnest2d/11f1a8e8b7344008edc3fa0d4ff7b09253b153bb/cmake_modules/FindClipper.cmake";
+    sha256 = "12z1400a796j1i9brppvya1nd6bycxq5vkpcw43zpjgsisch004h";
+  };
+  # Make a directory that contains all of the extra `.cmake` files,
+  # so we can provide it with `-DCMAKE_MODULE_PATH`.
+  # Note that CMake is case sensitive on non-Windows for these file names!
+  ExtraFindCmakeDir = runCommand "curaengine-cmake-dir" {} ''
+    mkdir -p $out
+    # ln -s ${FindStbCmakeDarknetROS} $out/Findstb.cmake
+    ln -s ${FindStbCmake} $out/FindStb.cmake
+    ln -s ${FindClipperCmake} $out/FindClipper.cmake
+  '';
 
+  in
 stdenv.mkDerivation rec {
   pname = "curaengine";
   version = "5.0.0";
 
+  # src = fetchFromGitHub {
+  #   owner = "Ultimaker";
+  #   repo = "CuraEngine";
+  #   # TODO: This upstream commit is slightly after the 5.0.0 release.
+  #   #       Switch back to `rev = version;` on the next release that has this fix:
+  #   #       https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
+  #   #       for https://github.com/Ultimaker/CuraEngine/issues/1650
+  #   rev = "41989f284a7350b9d70b0ae2d4e53b6a16adf9c9";
+  #   sha256 = "10kmv388mhgy4sl0jrb4x8ypm00176mxvzbf5b6z6639xzr98jnk";
+  # };
+  # src = lib.cleanSource /home/niklas/src/CuraEngine;
   src = fetchFromGitHub {
-    owner = "Ultimaker";
+    owner = "nh2";
     repo = "CuraEngine";
-    # TODO: Switch back to `rev = version;` on the next release that has this fix:
-    #       https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
-    #       for https://github.com/Ultimaker/CuraEngine/issues/1650
-    rev = "41989f284a7350b9d70b0ae2d4e53b6a16adf9c9";
-    sha256 = "10kmv388mhgy4sl0jrb4x8ypm00176mxvzbf5b6z6639xzr98jnk";
+    rev = "9be6b828b4a42866e5c407b1da4012dd6ad1c84c";
+    sha256 = "sha256-W26XY0o4xJ8zWoikIlHy0R9Q9lsu85DRrf8dLxkgGZ8=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    boost178 # Change to `boost` once nixpkgs default boost is >= 1.78
+    rapidjson
+    stb
+  ];
   buildInputs = [
     clipper
     libarcus
     protobuf
-    rapidjson
-    stb
   ];
 
-  cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
+  cmakeFlags = [
+    "-DCURA_ENGINE_VERSION=${version}"
+    # "-Darcus_DIR=${lib.getLib libarcus}/lib/cmake/Arcus"
+    # "-DCMAKE_PREFIX_PATH=${lib.getDev libarcus}/lib/cmake/Arcus"
+    # "--log-level=DEBUG"
+    # "-Dclipper_DIR=${lib.getLib clipper}"
+    # "-Dclipper_INCLUDE_DIR=${lib.getDev clipper}/include"
+    # "-Dclipper_LIBRARIES=${lib.getLib clipper}/lib"
+
+    #
+    "-DCMAKE_MODULE_PATH=${ExtraFindCmakeDir}"
+
+    # "-DStb_DIR=${lib.getDev stb}/include/stb" # used by `FindStbCmakeDarknetROS` above
+    "-DPC_Stb_INCLUDEDIR=${lib.getDev stb}" # used by `FindStbCmake` above
+
+    "-DCMAKE_VERBOSE_MAKEFILE=1"
+  ];
 
   meta = with lib; {
     description = "A powerful, fast and robust engine for processing 3D models into 3D printing instruction";
