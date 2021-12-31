From: "Alexander Tsvyashchenko" <ndl@endl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Addressed review comments
Date: Fri, 31 Dec 2021 17:05:48 +0000
Message-ID: <152971.patch.d507c399d1e8@nixpkgs.nixlore.dev>
In-Reply-To: <152971@nixpkgs.nixlore.dev>
References: <152971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152971/commits/d507c399d1e8fc94e9dafef36c2de3142352cc4c
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dm-tree/cmake.patch        | 113 ++++++++++++++----
 .../python-modules/dm-tree/default.nix        |  16 +--
 2 files changed, 100 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/dm-tree/cmake.patch b/pkgs/development/python-modules/dm-tree/cmake.patch
index 5c8653bdf995..e5698f457bc3 100644
--- a/pkgs/development/python-modules/dm-tree/cmake.patch
+++ b/pkgs/development/python-modules/dm-tree/cmake.patch
@@ -1,8 +1,8 @@
 diff --git a/tree/CMakeLists.txt b/tree/CMakeLists.txt
-index 5e7eb43..7ad6d1a 100644
+index 8f9946c..b9d6e9b 100644
 --- a/tree/CMakeLists.txt
 +++ b/tree/CMakeLists.txt
-@@ -50,62 +50,18 @@ if(APPLE)
+@@ -50,70 +50,80 @@ if(APPLE)
    set (CMAKE_FIND_FRAMEWORK LAST)
  endif()
  
@@ -19,43 +19,114 @@ index 5e7eb43..7ad6d1a 100644
 -    add_subdirectory(${pybind11_SOURCE_DIR} ${pybind11_BINARY_DIR})
 -    include_directories(${pybind11_INCLUDE_DIR})
 -endif()
-+find_package(pybind11 CONFIG REQUIRED)
- 
- # Needed to disable Abseil tests.
- set (BUILD_TESTING OFF)
- 
- # Include abseil-cpp.
+-
+-# Needed to disable Abseil tests.
+-set (BUILD_TESTING OFF)
+-
+-# Include abseil-cpp.
 -set(ABSEIL_VER 20210324.2)
 -include(ExternalProject)
+-set(ABSEIL_CMAKE_ARGS
+-    "-DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/abseil-cpp"
+-    "-DCMAKE_CXX_STANDARD=${CMAKE_CXX_STANDARD}"
+-    "-DCMAKE_CXX_COMPILER=${CMAKE_CXX_COMPILER}"
+-    "-DCMAKE_CXX_FLAGS=${CMAKE_CXX_FLAGS}"
+-    "-DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}"
+-    "-DCMAKE_POSITION_INDEPENDENT_CODE=${CMAKE_POSITION_INDEPENDENT_CODE}"
+-    "-DLIBRARY_OUTPUT_PATH=${CMAKE_SOURCE_DIR}/abseil-cpp/lib")
+-if(DEFINED CMAKE_OSX_ARCHITECTURES)
+-    set(ABSEIL_CMAKE_ARGS
+-        ${ABSEIL_CMAKE_ARGS}
+-        "-DCMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}")
++find_package(pybind11 CONFIG)
++
++if (NOT pybind11_FOUND)
++  # Fetch pybind to be able to use pybind11_add_module symbol.
++  set(PYBIND_VER v2.6.2)
++  include(FetchContent)
++  FetchContent_Declare(
++    pybind11
++    GIT_REPOSITORY https://github.com/pybind/pybind11
++    GIT_TAG        ${PYBIND_VER}
++  )
++  if(NOT pybind11_POPULATED)
++      FetchContent_Populate(pybind11)
++      add_subdirectory(${pybind11_SOURCE_DIR} ${pybind11_BINARY_DIR})
++      include_directories(${pybind11_INCLUDE_DIR})
++  endif()
+ endif()
 -ExternalProject_Add(abseil-cpp
 -  GIT_REPOSITORY    https://github.com/abseil/abseil-cpp.git
 -  GIT_TAG           ${ABSEIL_VER}
 -  PREFIX            ${CMAKE_SOURCE_DIR}/abseil-cpp
--  CMAKE_ARGS       -DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/abseil-cpp
--                   -DCMAKE_CXX_STANDARD=${CMAKE_CXX_STANDARD}
--                   -DCMAKE_CXX_COMPILER=${CMAKE_CXX_COMPILER}
--                   -DCMAKE_CXX_FLAGS=${CMAKE_CXX_FLAGS}
--                   -DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}
--                   -DCMAKE_POSITION_INDEPENDENT_CODE=${CMAKE_POSITION_INDEPENDENT_CODE}
--                   -DLIBRARY_OUTPUT_PATH=${CMAKE_SOURCE_DIR}/abseil-cpp/lib
+-  CMAKE_ARGS        ${ABSEIL_CMAKE_ARGS}
 -)
 -ExternalProject_Get_Property(abseil-cpp install_dir)
 -set(abseil_install_dir ${install_dir})
 -include_directories (${abseil_install_dir}/include)
 -
-+find_package(absl REQUIRED)
  
  # Define pybind11 tree module.
  pybind11_add_module(_tree tree.h tree.cc)
 -add_dependencies(_tree abseil-cpp)
--
+ 
 -if (WIN32 OR MSVC)
 -    set(ABSEIL_LIB_PREF "absl")
 -    set(LIB_SUFF "lib")
--else()
++find_package(absl)
++
++if (NOT absl_FOUND)
++  # Needed to disable Abseil tests.
++  set (BUILD_TESTING OFF)
++
++  # Include abseil-cpp.
++  set(ABSEIL_VER 20210324.2)
++  include(ExternalProject)
++  set(ABSEIL_CMAKE_ARGS
++      "-DCMAKE_INSTALL_PREFIX=${CMAKE_SOURCE_DIR}/abseil-cpp"
++      "-DCMAKE_CXX_STANDARD=${CMAKE_CXX_STANDARD}"
++      "-DCMAKE_CXX_COMPILER=${CMAKE_CXX_COMPILER}"
++      "-DCMAKE_CXX_FLAGS=${CMAKE_CXX_FLAGS}"
++      "-DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}"
++      "-DCMAKE_POSITION_INDEPENDENT_CODE=${CMAKE_POSITION_INDEPENDENT_CODE}"
++      "-DLIBRARY_OUTPUT_PATH=${CMAKE_SOURCE_DIR}/abseil-cpp/lib")
++  if(DEFINED CMAKE_OSX_ARCHITECTURES)
++      set(ABSEIL_CMAKE_ARGS
++          ${ABSEIL_CMAKE_ARGS}
++          "-DCMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}")
++  endif()
++  ExternalProject_Add(abseil-cpp
++    GIT_REPOSITORY    https://github.com/abseil/abseil-cpp.git
++    GIT_TAG           ${ABSEIL_VER}
++    PREFIX            ${CMAKE_SOURCE_DIR}/abseil-cpp
++    CMAKE_ARGS        ${ABSEIL_CMAKE_ARGS}
++  )
++  ExternalProject_Get_Property(abseil-cpp install_dir)
++  set(abseil_install_dir ${install_dir})
++  include_directories (${abseil_install_dir}/include)
++
++  add_dependencies(_tree abseil-cpp)
++
++  if (WIN32 OR MSVC)
++      set(ABSEIL_LIB_PREF "absl")
++      set(LIB_SUFF "lib")
++  else()
++      set(ABSEIL_LIB_PREF "libabsl")
++      set(LIB_SUFF "a")
++  endif()
++
++  # Link abseil static libs.
++  # We don't use find_library here to force cmake to build abseil before linking.
++  set(ABSEIL_LIBS int128 raw_hash_set raw_logging_internal strings throw_delegate)
++  foreach(ABSEIL_LIB IN LISTS ABSEIL_LIBS)
++    target_link_libraries(_tree PRIVATE
++        "${abseil_install_dir}/lib/${ABSEIL_LIB_PREF}_${ABSEIL_LIB}.${LIB_SUFF}")
++  endforeach()
+ else()
 -    set(ABSEIL_LIB_PREF "libabsl")
 -    set(LIB_SUFF "a")
--endif()
++  target_link_libraries(_tree PRIVATE absl::int128 absl::raw_hash_set absl::raw_logging_internal absl::strings absl::throw_delegate)
+ endif()
  
 -# Link abseil static libs.
 -# We don't use find_library here to force cmake to build abseil before linking.
@@ -64,7 +135,7 @@ index 5e7eb43..7ad6d1a 100644
 -  target_link_libraries(_tree PRIVATE
 -      "${abseil_install_dir}/lib/${ABSEIL_LIB_PREF}_${ABSEIL_LIB}.${LIB_SUFF}")
 -endforeach()
-+target_link_libraries(_tree PRIVATE absl::int128 absl::raw_hash_set absl::raw_logging_internal absl::strings absl::throw_delegate)
- 
+-
  # Make the module private to tree package.
  set_target_properties(_tree PROPERTIES OUTPUT_NAME tree/_tree)
+ 
diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index b72f8071dcc0..307e932aae39 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -1,10 +1,10 @@
-{ lib
-, cmake
-, fetchFromGitHub
-, buildPythonPackage
-, abseil-cpp
+{ abseil-cpp
 , absl-py
 , attrs
+, buildPythonPackage
+, cmake
+, fetchFromGitHub
+, lib
 , numpy
 , pybind11
 , wrapt
@@ -13,13 +13,13 @@
 buildPythonPackage rec {
   pname = "dm-tree";
   # As of 2021-12-29, the latest stable version still builds with Bazel.
-  version = "42e87fda83278e2eb32bb55225e1d1511e77c10c";
+  version = "unstable-2021-12-20";
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "tree";
-    rev = "${version}";
-    sha256 = "0bnvnn6m54jp5sr7lbvakdmhbrh2myv79ffmrgl7yjp13mz03lqi";
+    rev = "b452e5c2743e7489b4ba7f16ecd51c516d7cd8e3";
+    sha256 = "1r187xwpvnnj98lyasngcv3lbxz0ziihpl5dbnjbfbjr0kh6z0j9";
   };
 
   patches = [
