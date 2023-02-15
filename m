From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alice-vision: init at 2.4.0
Date: Wed, 15 Feb 2023 00:18:19 +0000
Message-ID: <216403.patch.73e6682d3f9f@nixpkgs.nixlore.dev>
In-Reply-To: <216403@nixpkgs.nixlore.dev>
References: <216403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216403/commits/73e6682d3f9f6aa862d0fe61e607b75b0527e85a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/alice-vision/FindClp.cmake      |  21 +++
 .../alice-vision/FindCoinUtils.cmake          |  21 +++
 .../libraries/alice-vision/FindOsi.cmake      |  22 +++
 ...ke-disable-optimize-for-architecture.patch |  12 ++
 .../libraries/alice-vision/default.nix        | 144 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 222 insertions(+)
 create mode 100644 pkgs/development/libraries/alice-vision/FindClp.cmake
 create mode 100644 pkgs/development/libraries/alice-vision/FindCoinUtils.cmake
 create mode 100644 pkgs/development/libraries/alice-vision/FindOsi.cmake
 create mode 100644 pkgs/development/libraries/alice-vision/cmake-disable-optimize-for-architecture.patch
 create mode 100644 pkgs/development/libraries/alice-vision/default.nix

diff --git a/pkgs/development/libraries/alice-vision/FindClp.cmake b/pkgs/development/libraries/alice-vision/FindClp.cmake
new file mode 100644
index 000000000000..c669f682ef3a
--- /dev/null
+++ b/pkgs/development/libraries/alice-vision/FindClp.cmake
@@ -0,0 +1,21 @@
+find_package(PkgConfig QUIET)
+if(PKG_CONFIG_FOUND)
+  pkg_check_modules(PC_CLP IMPORTED_TARGET clp)
+
+  add_library(Coin::Clp ALIAS PkgConfig::PC_CLP)
+endif()
+
+find_path(CLP_INCLUDE_DIRS
+          NAMES ClpConfig.h
+          HINTS ${PC_CLP_INCLUDE_DIRS})
+
+if (EXISTS "${CLP_INCLUDE_DIRS}/ClpConfig.h")
+  file(STRINGS "${CLP_INCLUDE_DIRS}/ClpConfig.h" clp_version_str REGEX "^#define[\t ]+CLP_VERSION[\t ]+\".*\"")
+  string(REGEX REPLACE "^#define[\t ]+CLP_VERSION[\t ]+\"([^\"]*)\".*" "\\1" Clp_VERSION "${clp_version_str}")
+endif()
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(Clp
+  REQUIRED_VARS CLP_INCLUDE_DIRS
+  VERSION_VAR Clp_VERSION
+	)
diff --git a/pkgs/development/libraries/alice-vision/FindCoinUtils.cmake b/pkgs/development/libraries/alice-vision/FindCoinUtils.cmake
new file mode 100644
index 000000000000..93e0aec630cf
--- /dev/null
+++ b/pkgs/development/libraries/alice-vision/FindCoinUtils.cmake
@@ -0,0 +1,21 @@
+find_package(PkgConfig QUIET)
+if(PKG_CONFIG_FOUND)
+  pkg_check_modules(PC_COINUTILS IMPORTED_TARGET coinutils)
+
+  add_library(Coin::CoinUtils ALIAS PkgConfig::PC_COINUTILS)
+endif()
+
+find_path(COINUTILS_INCLUDE_DIRS
+          NAMES CoinUtilsConfig.h
+          HINTS ${PC_COINUTILS_INCLUDE_DIRS})
+
+if (EXISTS "${COINUTILS_INCLUDE_DIRS}/CoinUtilsConfig.h")
+  file(STRINGS "${COINUTILS_INCLUDE_DIRS}/CoinUtilsConfig.h" coinutils_version_str REGEX "^#define[\t ]+COINUTILS_VERSION[\t ]+\".*\"")
+  string(REGEX REPLACE "^#define[\t ]+COINUTILS_VERSION[\t ]+\"([^\"]*)\".*" "\\1" CoinUtils_VERSION "${coinutils_version_str}")
+endif()
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(CoinUtils
+  REQUIRED_VARS COINUTILS_INCLUDE_DIRS
+  VERSION_VAR CoinUtils_VERSION
+	)
diff --git a/pkgs/development/libraries/alice-vision/FindOsi.cmake b/pkgs/development/libraries/alice-vision/FindOsi.cmake
new file mode 100644
index 000000000000..1aa5fa8d41ba
--- /dev/null
+++ b/pkgs/development/libraries/alice-vision/FindOsi.cmake
@@ -0,0 +1,22 @@
+find_package(PkgConfig QUIET)
+if(PKG_CONFIG_FOUND)
+  pkg_check_modules(PC_OSI IMPORTED_TARGET osi)
+
+  add_library(Coin::Osi ALIAS PkgConfig::PC_OSI)
+endif()
+
+find_path(OSI_INCLUDE_DIRS
+          NAMES OsiConfig.h
+          HINTS ${PC_OSI_INCLUDE_DIRS})
+
+if (EXISTS "${OSI_INCLUDE_DIRS}/OsiConfig.h")
+  file(STRINGS "${OSI_INCLUDE_DIRS}/OsiConfig.h" osi_version_str REGEX "^#define[\t ]+OSI_VERSION[\t ]+\".*\"")
+  string(REGEX REPLACE "^#define[\t ]+OSI_VERSION[\t ]+\"([^\"]*)\".*" "\\1" Osi_VERSION "${osi_version_str}")
+endif()
+
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(Osi
+  REQUIRED_VARS OSI_INCLUDE_DIRS
+  VERSION_VAR Osi_VERSION
+	)
diff --git a/pkgs/development/libraries/alice-vision/cmake-disable-optimize-for-architecture.patch b/pkgs/development/libraries/alice-vision/cmake-disable-optimize-for-architecture.patch
new file mode 100644
index 000000000000..737bf0c65eaf
--- /dev/null
+++ b/pkgs/development/libraries/alice-vision/cmake-disable-optimize-for-architecture.patch
@@ -0,0 +1,12 @@
+diff --git a/nix/store/ipz4izl82p822flysklls9bnm686ay14-source/src/CMakeLists.txt b/pkgs/applications/graphics/alice-vision/CMakeLists.txt
+index 118281d65cb..85b15586452 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -178,7 +178,6 @@ endif()
+ set(CMAKE_MODULE_PATH
+   ${CMAKE_MODULE_PATH} ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
+ include(OptimizeForArchitecture)
+-OptimizeForArchitecture()
+ set(ALICEVISION_HAVE_SSE 0)
+ if(SSE2_FOUND OR TARGET_ARCHITECTURE STREQUAL "native")
+   if(MSVC AND NOT ${CMAKE_CL_64})
diff --git a/pkgs/development/libraries/alice-vision/default.nix b/pkgs/development/libraries/alice-vision/default.nix
new file mode 100644
index 000000000000..cb18597de92c
--- /dev/null
+++ b/pkgs/development/libraries/alice-vision/default.nix
@@ -0,0 +1,144 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+
+, alembic
+, assimp
+, boost
+, ceres-solver
+, clp
+, cctag
+, eigen
+, flann
+, geogram
+, lemon-graph
+, nanoflann
+, opencv
+, openexr
+, openimageio
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "alice-vision";
+  version = "unstable-2023-02-07";
+
+  outputs = [ "lib" "dev" "out" ];
+
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = "AliceVision";
+    rev = "ad8f3c2b6b32fa64153d98f6d293219011086b1d";
+    hash = "sha256-iCN7mvlLlKn0Ub0jhgvk6nxXbMo6VcMZD4EWy3xu50o=";
+  };
+
+  # Instead of using dependencies from Git submodules, we use Nix packages
+  # This speeds up fetching and reduces the source archive size
+  #
+  # Upstream uses patched Clp/Osi/CoinUtils containing CMake build scripts.
+  # Instead of the patched versions, we re-use our packages and add CMake
+  # find modules that use the pkg-config files already generated by those
+  # dependencies.
+  postPatch =
+    let
+      findModules = [
+        ./FindClp.cmake
+        ./FindOsi.cmake
+        ./FindCoinUtils.cmake
+      ];
+    in
+    ''
+      rmdir src/dependencies/nanoflann
+      ln -s ${nanoflann} src/dependencies/nanoflann
+
+      mkdir modules
+      cp ${./FindClp.cmake} modules/FindClp.cmake
+      cp ${./FindOsi.cmake} modules/FindOsi.cmake
+      cp ${./FindCoinUtils.cmake} modules/FindCoinUtils.cmake
+
+      substituteInPlace src/CMakeLists.txt \
+        --replace 'cmake_minimum_required(VERSION 3.11)' 'cmake_minimum_required(VERSION 3.11)''\nlist(PREPEND CMAKE_MODULE_PATH ''${CMAKE_CURRENT_SOURCE_DIR}/../modules)' \
+    '';
+
+  patches = [
+    # Don't optimize for the host processor (could lead to reproducibility issues)
+    ./cmake-disable-optimize-for-architecture.patch
+  ];
+
+  cmakeFlags = [
+    # Disable most binaries - most of them don't build due to compile errors
+    "-DALICEVISION_BUILD_DOC=OFF"
+    "-DALICEVISION_BUILD_TESTS=OFF"
+    "-DALICEVISION_BUILD_EXAMPLES=OFF"
+    "-DALICEVISION_BUILD_SOFTWARE=OFF"
+
+    "-DALICEVISION_USE_OPENCV=ON"
+    "-DALICEVISION_USE_OPENCV_CONTRIB=ON"
+    "-DALICEVISION_USE_CCTAG=ON"
+    # Could be enabled, but does not compile as of v2.4.0 (upstream bug)
+    # "-DALICEVISION_USE_OCVSIFT=ON"
+    "-DALICEVISION_USE_ALEMBIC=ON"
+
+    "-DALICEVISION_USE_UNCERTAINTYTE=OFF"
+    "-DALICEVISION_USE_APRILTAG=OFF"
+    "-DALICEVISION_USE_CUDA=OFF"
+    "-DALICEVISION_USE_MESHSDFILTER=OFF"
+    "-DALICEVISION_USE_POPSIFT=OFF"
+    "-DALICEVISION_USE_OPENGV=OFF"
+
+    "-DALICEVISION_REQUIRE_CERES_WITH_SUITESPARSE=ON"
+
+    # Note: Don't explicitly set ALICEVISION_USE_INTERNAL_FLANN or ALICEVISION_USE_INTERNAL_LEMON
+    # to OFF, as that will cause the opposite effect since the CMake script only checks whether these
+    # variables are defined (instead of picking up their value).
+
+    "-DFLANN_INCLUDE_DIR_HINTS=${flann}"
+    "-DLEMON_INCLUDE_DIR_HINTS=${lemon-graph}"
+  ];
+
+  # Remove third-party dependency headers
+  postInstall = ''
+    mv $out/share $dev
+    mv $out/include/aliceVision/* $dev/include/aliceVision
+    mv $out/include/aliceVision_dependencies $dev/include
+    rmdir $out/include/aliceVision
+    rmdir $out/include
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    assimp
+    eigen
+    flann
+    geogram
+    lemon-graph
+    nanoflann
+    openexr
+  ];
+
+  propagatedBuildInputs = [
+    alembic
+    boost
+    cctag
+    ceres-solver
+    clp
+    opencv
+    openimageio
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "Photogrammetric Computer Vision Framework which provides a 3D Reconstruction and Camera Tracking algorithms";
+    homepage = "https://alicevision.org";
+    downloadPage = "https://github.com/alicevision/AliceVision";
+    license = with licenses; [ mpl20 mit ];
+    maintainers = with maintainers; [ tmarkus ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec05450002f1..4fea398d00ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19224,6 +19224,8 @@ with pkgs;
 
   alass = callPackage ../applications/video/alass { };
 
+  alice-vision = callPackage ../development/libraries/alice-vision { };
+
   allegro = allegro4;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
