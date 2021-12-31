From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python3Packages.opensfm: init at 0.5.2
Date: Fri, 31 Dec 2021 15:49:36 +0000
Message-ID: <152957.patch.f2464ea7adb4@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957/commits/f2464ea7adb415d3a5ef1981a470b011be80315f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opensfm/default.nix        | 111 ++++++++++
 .../python-modules/opensfm/fix-cmake.patch    | 197 ++++++++++++++++++
 .../opensfm/fix-report-generation.patch       |  14 ++
 .../python-modules/opensfm/fix-scripts.patch  |  41 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 365 insertions(+)
 create mode 100644 pkgs/development/python-modules/opensfm/default.nix
 create mode 100644 pkgs/development/python-modules/opensfm/fix-cmake.patch
 create mode 100644 pkgs/development/python-modules/opensfm/fix-report-generation.patch
 create mode 100644 pkgs/development/python-modules/opensfm/fix-scripts.patch

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
new file mode 100644
index 000000000000..7d801509222a
--- /dev/null
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -0,0 +1,111 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cmake
+, opencv
+, opencv4
+, ceres-solver
+, suitesparse
+, metis
+, eigen
+, pkg-config
+, pybind11
+, numpy
+, pyyaml
+, lapack
+, gtest
+, gflags
+, glog
+, pytestCheckHook
+, networkx
+, pillow
+, exifread
+, gpxpy
+, pyproj
+, python-dateutil
+, joblib
+, repoze_lru
+, xmltodict
+, cloudpickle
+, scipy
+, sphinx
+, matplotlib
+, fpdf
+}:
+
+buildPythonPackage rec {
+  pname = "OpenSfM";
+  version = "0.5.2";
+  src = fetchFromGitHub {
+    owner = "mapillary";
+    repo = "OpenSfM";
+    # Fixing by commit-id until the upstream issues are solved
+    rev = "2a1c9be07f47f6e26f87fedf8275fcf8ff7b8487";
+    sha256 = "sha256-CARPFuYypgV1YcqZp//Qws8YrV25Z+w/dWB7MbFAKys=";
+    fetchSubmodules = true;
+  };
+  nativeBuildInputs = [ cmake pkg-config sphinx ];
+  buildInputs = [
+    opencv
+    ceres-solver.dev
+    suitesparse
+    metis
+    eigen
+    lapack
+    gflags
+    gtest
+    glog
+  ];
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    pyyaml
+    opencv4
+    networkx
+    pillow
+    matplotlib
+    fpdf
+    exifread
+    gpxpy
+    pyproj
+    python-dateutil
+    joblib
+    repoze_lru
+    xmltodict
+    cloudpickle
+  ];
+  checkInputs = [ pytestCheckHook ];
+  dontUseCmakeBuildDir = true;
+  cmakeFlags = [
+    "-Bcmake_build"
+    "-Sopensfm/src"
+  ];
+  patches = [
+    ./fix-cmake.patch
+    ./fix-scripts.patch
+    ./fix-report-generation.patch
+  ];
+  postPatch = ''
+    # Use upstream means of discovery instead
+    # (exported cmake targets and pkg-config).
+    # Also see the ./fix-cmake.patch
+    rm opensfm/src/cmake/FindEigen.cmake
+    rm opensfm/src/cmake/FindCeres.cmake
+    rm opensfm/src/cmake/FindGlog.cmake
+    rm opensfm/src/cmake/FindGflags.cmake
+    rm -rf opensfm/src/third_party/gtest
+
+    # HAHOG is the default descriptor.
+    # We'll test both HAHOG and SIFT because this is
+    # where segfaults might be introduced in future
+    echo 'feature_type: SIFT' >> data/berlin/config.yaml
+    echo 'feature_type: HAHOG' >> data/lund/config.yaml
+  '';
+  pythonImportsCheck = [ "opensfm" ];
+  meta = {
+    maintainers = [ lib.maintainers.SomeoneSerge ];
+    license = lib.licenses.bsd2;
+    description = "Open source Structure-from-Motion pipeline from Mapillary";
+    homepage = "https://opensfm.org/";
+  };
+}
diff --git a/pkgs/development/python-modules/opensfm/fix-cmake.patch b/pkgs/development/python-modules/opensfm/fix-cmake.patch
new file mode 100644
index 000000000000..cbeecc4e9b52
--- /dev/null
+++ b/pkgs/development/python-modules/opensfm/fix-cmake.patch
@@ -0,0 +1,197 @@
+diff --git a/opensfm/src/CMakeLists.txt b/opensfm/src/CMakeLists.txt
+index 5eb68186..6087bdee 100644
+--- a/opensfm/src/CMakeLists.txt
++++ b/opensfm/src/CMakeLists.txt
+@@ -49,12 +49,15 @@ if (OPENMP_FOUND)
+   set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${OpenMP_CXX_FLAGS}")
+ endif()
+ 
++find_package(gflags REQUIRED)
++
+ find_package(LAPACK)
+ find_package(SuiteSparse)
+-find_package(Eigen REQUIRED)
++find_package(Eigen3 REQUIRED)
++
++find_package(glog REQUIRED)
++find_package(GTest REQUIRED)
+ find_package(Ceres REQUIRED)
+-find_package(Gflags REQUIRED)
+-find_package(Glog REQUIRED)
+ 
+ find_package(OpenCV)
+ # OpenCV's OpenCVConfig will enforce imgcodecs for < 3.0
+@@ -85,20 +88,13 @@ option(OPENSFM_BUILD_TESTS "Build OpenSfM unit tests." on)
+ 
+ if (OPENSFM_BUILD_TESTS)
+   enable_testing()
+-  include_directories(third_party/gtest)
+-  add_definitions(-DCERES_GFLAGS_NAMESPACE=${GFLAGS_NAMESPACE})
+-
+-  add_library(gtest
+-              third_party/gtest/gmock_gtest_all.cc
+-              third_party/gtest/gmock_main.cc)
+-  target_include_directories(gtest PRIVATE ${GFLAGS_INCLUDE_DIR})
+ 
+   set(TEST_MAIN test_main)
+   add_library(${TEST_MAIN} testing_main.cc)
+   target_link_libraries(${TEST_MAIN}
+-                        ${GFLAGS_LIBRARY}
+-                        ${GLOG_LIBRARY}
+-                        gtest)
++      gflags
++      glog::glog
++      GTest::gtest)
+ endif()
+ 
+ ####### OpenSfM libraries #######
+diff --git a/opensfm/src/bundle/CMakeLists.txt b/opensfm/src/bundle/CMakeLists.txt
+index 8d8c272c..42e44b71 100644
+--- a/opensfm/src/bundle/CMakeLists.txt
++++ b/opensfm/src/bundle/CMakeLists.txt
+@@ -17,7 +17,7 @@ set(BUNDLE_FILES
+ add_library(bundle ${BUNDLE_FILES})
+ target_link_libraries(bundle
+   PRIVATE
+-    ${CERES_LIBRARIES}
++    Ceres::ceres
+     ${LAPACK_LIBRARIES}
+     ${SUITESPARSE_LIBRARIES}
+     foundation
+@@ -28,7 +28,7 @@ endif()
+ if (SUITESPARSE_FOUND)
+     target_include_directories(bundle PRIVATE ${SUITESPARSE_INCLUDE_DIRS})
+ endif()
+-target_include_directories(bundle PRIVATE ${CERES_INCLUDE_DIR} ${CMAKE_SOURCE_DIR})
++target_include_directories(bundle PRIVATE ${CMAKE_SOURCE_DIR})
+ 
+ if (OPENSFM_BUILD_TESTS)
+     set(BUNDLE_TEST_FILES
+@@ -36,12 +36,13 @@ if (OPENSFM_BUILD_TESTS)
+         test/bundle_data_test.cc
+     )
+     add_executable(bundle_test ${BUNDLE_TEST_FILES})
+-    target_include_directories(bundle_test PRIVATE ${CMAKE_SOURCE_DIR} ${EIGEN_INCLUDE_DIRS} ${GMOCK_INCLUDE_DIRS})
++    target_include_directories(bundle_test PRIVATE ${CMAKE_SOURCE_DIR} ${GMOCK_INCLUDE_DIRS})
+     target_link_libraries(bundle_test
+-                        PUBLIC
+-                        bundle
+-                        geometry
+-                        ${TEST_MAIN})
++        PUBLIC
++        bundle
++        geometry
++        Eigen3::Eigen
++        ${TEST_MAIN})
+     add_test(bundle_test bundle_test)
+ endif()
+ 
+diff --git a/opensfm/src/foundation/CMakeLists.txt b/opensfm/src/foundation/CMakeLists.txt
+index 8da92eaf..3b6c39e6 100644
+--- a/opensfm/src/foundation/CMakeLists.txt
++++ b/opensfm/src/foundation/CMakeLists.txt
+@@ -13,6 +13,7 @@ add_library(foundation ${FOUNDATION_FILES})
+ target_link_libraries(foundation
+   PUBLIC
+     pybind11
++    Eigen3::Eigen
+     ${OpenCV_LIBS}
+     ${OpenMP_libomp_LIBRARY}
+   PRIVATE
+@@ -21,7 +22,6 @@ target_link_libraries(foundation
+ )
+ target_include_directories(foundation
+   PUBLIC
+-    ${EIGEN_INCLUDE_DIRS}
+     ${PYTHON_INCLUDE_DIRS}
+     ${CMAKE_SOURCE_DIR}
+     ${OpenMP_CXX_INCLUDE_DIR}
+@@ -37,6 +37,7 @@ if (OPENSFM_BUILD_TESTS)
+     target_link_libraries(foundation_test
+                           PUBLIC
+                           foundation
++                          Eigen3::Eigen
+                           ${TEST_MAIN})
+     add_test(foundation_test foundation_test)
+ endif()
+diff --git a/opensfm/src/geo/CMakeLists.txt b/opensfm/src/geo/CMakeLists.txt
+index c1449434..5a9c8376 100644
+--- a/opensfm/src/geo/CMakeLists.txt
++++ b/opensfm/src/geo/CMakeLists.txt
+@@ -5,6 +5,8 @@ set(GEO_FILES
+ )
+ add_library(geo ${GEO_FILES})
+ target_link_libraries(geo
++  PUBLIC
++    Eigen3::Eigen
+   PRIVATE
+     foundation
+ )
+@@ -15,10 +17,11 @@ if (OPENSFM_BUILD_TESTS)
+         test/geo_test.cc
+     )
+     add_executable(geo_test ${GEO_TEST_FILES})
+-    target_include_directories(geo_test PRIVATE ${CMAKE_SOURCE_DIR} ${EIGEN_INCLUDE_DIRS})
++    target_include_directories(geo_test PRIVATE ${CMAKE_SOURCE_DIR})
+     target_link_libraries(geo_test
+                         PUBLIC
+                         geo
++                        Eigen3::Eigen
+                         ${TEST_MAIN})
+     add_test(geo_test geo_test)
+ endif()
+diff --git a/opensfm/src/geometry/CMakeLists.txt b/opensfm/src/geometry/CMakeLists.txt
+index b407444c..5bba9918 100644
+--- a/opensfm/src/geometry/CMakeLists.txt
++++ b/opensfm/src/geometry/CMakeLists.txt
+@@ -22,8 +22,9 @@ add_library(geometry ${GEOMETRY_FILES})
+ target_link_libraries(geometry
+   PRIVATE
+     foundation
++    Ceres::ceres
+ )
+-target_include_directories(geometry PUBLIC ${CMAKE_SOURCE_DIR} ${CERES_INCLUDE_DIR})
++target_include_directories(geometry PUBLIC ${CMAKE_SOURCE_DIR})
+ 
+ if (OPENSFM_BUILD_TESTS)
+     set(GEOMETRY_TEST_FILES
+@@ -37,6 +38,7 @@ if (OPENSFM_BUILD_TESTS)
+     target_link_libraries(geometry_test
+                         PUBLIC
+                         geometry
++                        Eigen3::Eigen
+                         ${TEST_MAIN})
+     add_test(geometry_test geometry_test)
+ endif()
+diff --git a/opensfm/src/map/CMakeLists.txt b/opensfm/src/map/CMakeLists.txt
+index 3e31be2e..be97ed09 100644
+--- a/opensfm/src/map/CMakeLists.txt
++++ b/opensfm/src/map/CMakeLists.txt
+@@ -21,6 +21,7 @@ add_library(map ${MAP_FILES})
+ target_link_libraries(map
+   PUBLIC
+     pybind11
++    Eigen3::Eigen
+   PRIVATE
+     geo
+     geometry
+diff --git a/opensfm/src/sfm/CMakeLists.txt b/opensfm/src/sfm/CMakeLists.txt
+index cc7223a4..98c28f41 100644
+--- a/opensfm/src/sfm/CMakeLists.txt
++++ b/opensfm/src/sfm/CMakeLists.txt
+@@ -8,12 +8,14 @@ set(SFM_FILES
+ )
+ add_library(sfm ${SFM_FILES})
+ target_link_libraries(sfm
++  PUBLIC
++    Eigen3::Eigen
+   PRIVATE
+     foundation
+     map
+     bundle
+ )
+-target_include_directories(sfm PUBLIC ${EIGEN_INCLUDE_DIRS} ${CMAKE_SOURCE_DIR})
++target_include_directories(sfm PUBLIC ${CMAKE_SOURCE_DIR})
+ 
+ if (OPENSFM_BUILD_TESTS)
+     set(SFM_TEST_FILES
diff --git a/pkgs/development/python-modules/opensfm/fix-report-generation.patch b/pkgs/development/python-modules/opensfm/fix-report-generation.patch
new file mode 100644
index 000000000000..7153331aecdd
--- /dev/null
+++ b/pkgs/development/python-modules/opensfm/fix-report-generation.patch
@@ -0,0 +1,14 @@
+diff --git a/opensfm/report.py b/opensfm/report.py
+index fa68f07e..c2d142c8 100644
+--- a/opensfm/report.py
++++ b/opensfm/report.py
+@@ -39,6 +39,9 @@ class Report:
+ 
+     def save_report(self, filename):
+         bytestring = self.pdf.output(dest="S")
++        if isinstance(bytestring, str):
++            bytestring = bytestring.encode("utf8")
++
+         with self.io_handler.open(
+             os.path.join(self.output_path, filename), "wb"
+         ) as fwb:
diff --git a/pkgs/development/python-modules/opensfm/fix-scripts.patch b/pkgs/development/python-modules/opensfm/fix-scripts.patch
new file mode 100644
index 000000000000..634820a32755
--- /dev/null
+++ b/pkgs/development/python-modules/opensfm/fix-scripts.patch
@@ -0,0 +1,41 @@
+diff --git a/bin/opensfm b/bin/opensfm
+index b5ee4b15..f05c0d1c 100755
+--- a/bin/opensfm
++++ b/bin/opensfm
+@@ -1,12 +1,6 @@
+-#!/bin/bash
++#!/usr/bin/env bash
+ set -e
+ 
+ DIR=$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )
+ 
+-if [ -x "$(command -v python3)" ]; then
+-    PYTHON=python3
+-else
+-    PYTHON=python
+-fi
+-
+-"$PYTHON" "$DIR"/opensfm_main.py "$@"
++exec "$DIR"/opensfm_main.py "$@"
+diff --git a/bin/opensfm_main.py b/bin/opensfm_main.py
+index 31249e12..cc71560c 100755
+--- a/bin/opensfm_main.py
++++ b/bin/opensfm_main.py
+@@ -1,3 +1,5 @@
++#!/usr/bin/env python
++
+ import sys
+ from os.path import abspath, join, dirname
+ 
+diff --git a/setup.py b/setup.py
+index 1120717f..438a16db 100644
+--- a/setup.py
++++ b/setup.py
+@@ -71,6 +71,7 @@ setuptools.setup(
+     scripts=[
+         "bin/opensfm_run_all",
+         "bin/opensfm",
++        "bin/opensfm_main.py",
+     ],
+     package_data={
+         "opensfm": [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 48a406b15909..423dcaf1e6f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5691,6 +5691,8 @@ in {
 
   opensensemap-api = callPackage ../development/python-modules/opensensemap-api { };
 
+  opensfm = callPackage ../development/python-modules/opensfm { };
+
   openshift = callPackage ../development/python-modules/openshift { };
 
   opensimplex = callPackage ../development/python-modules/opensimplex { };
