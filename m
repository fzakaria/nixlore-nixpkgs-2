From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gmp
Date: Sun, 14 Aug 2022 13:37:54 +0000
Message-ID: <186658.patch.95623a327a60@nixpkgs.nixlore.dev>
In-Reply-To: <186658@nixpkgs.nixlore.dev>
References: <186658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186658/commits/95623a327a609924a386fb992dce4bbbc89ecd4f
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/bls-signatures/default.nix      |  6 +-
 .../dont_fetch_dependencies.patch             | 81 +++++++------------
 2 files changed, 34 insertions(+), 53 deletions(-)

diff --git a/pkgs/development/libraries/bls-signatures/default.nix b/pkgs/development/libraries/bls-signatures/default.nix
index e5541ab31f5f..cc0fa1b313e5 100644
--- a/pkgs/development/libraries/bls-signatures/default.nix
+++ b/pkgs/development/libraries/bls-signatures/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "bls-signatures";
-  version = "1.0.6";
+  version = "1.0.14";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "bls-signatures";
-    rev = "1.0.6";
-    sha256 = "sha256-viP9IcYXg4BGndvildVZXICMrTtMmNyezc2Sbu/oZyk=";
+    rev = "1.0.14";
+    sha256 = "sha256-nUBvjCjhQ6GSO8GBZ0oFAGWoR+lclk/vgu2uJRzhYNw=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
index eaaff70fe2d2..6f08f0cb9294 100644
--- a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
+++ b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
@@ -1,11 +1,13 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 6922167..269ff1e 100644
+index 7922652..5419288 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -30,33 +30,9 @@ set(CMAKE_MODULE_PATH
- 
- include(FetchContent)
+@@ -28,52 +28,14 @@ set(CMAKE_MODULE_PATH
+   ${CMAKE_CURRENT_SOURCE_DIR}/cmake_modules
+ )
  
+-include(FetchContent)
+-
 -FetchContent_Declare(Sodium
 -  GIT_REPOSITORY https://github.com/AmineKhaldi/libsodium-cmake.git
 -  # Latest commit at the moment this was added here
@@ -21,7 +23,7 @@ index 6922167..269ff1e 100644
 -  set(RELIC_GIT_TAG "origin/main")
 -else ()
 -  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
--  set(RELIC_GIT_TAG "1d98e5abf3ca5b14fd729bd5bcced88ea70ecfd7")
+-  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
 -endif ()
 -
 -message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
@@ -31,20 +33,29 @@ index 6922167..269ff1e 100644
 -  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
 -  GIT_TAG ${RELIC_GIT_TAG}
 -)
--
--# Relic related options
  
- set(STBIN TRUE)
- find_package(gmp)
-@@ -120,7 +96,6 @@ set(FP_PMERS "off" CACHE STRING "")
- set(FPX_METHD "INTEG;INTEG;LAZYR" CACHE STRING "")
- set(EP_PLAIN "off" CACHE STRING "")
- set(EP_SUPER "off" CACHE STRING "")
--# Disable relic tests and benchmarks
- set(TESTS "0" CACHE STRING "Relic - Number of times each test is ran")
- set(BENCH "0" CACHE STRING "Relic - Number of times each benchmark is ran")
+ # Relic related options
+ 
+ set(STBIN "off" CACHE STRING "Relic - Build static binaries")
  
-@@ -129,8 +104,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
+-find_package(gmp)
+-if (GMP_FOUND)
+-  message(STATUS "Found libgmp")
+-  set(ARITH "gmp" CACHE STRING "")
+-else()
+-  set(ARITH "easy" CACHE STRING "")
+-endif()
+-
+-if(CMAKE_SIZEOF_VOID_P EQUAL 4)
+-  set(WSIZE "32" CACHE STRING "Relic - Processor word size")
+-else()
+-  set(WSIZE "64" CACHE STRING "Relic - Processor word size")
+-endif()
+-
+ if(EMSCRIPTEN)
+   # emscripten needs arch set to be none since it can't compile assembly
+   set(ARCH "" CACHE STRING "")
+@@ -128,8 +90,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
  set(PP_EXT "LAZYR" CACHE STRING "")
  set(PP_METHD "LAZYR;OATEP" CACHE STRING "")
  
@@ -53,38 +64,8 @@ index 6922167..269ff1e 100644
  add_subdirectory(src)
  
  if(EMSCRIPTEN)
-diff --git a/cmake-build-debug/.cmake/api/v1/query/cache-v2 b/cmake-build-debug/.cmake/api/v1/query/cache-v2
-new file mode 100644
-index 0000000..e69de29
-diff --git a/cmake-build-debug/.cmake/api/v1/query/cmakeFiles-v1 b/cmake-build-debug/.cmake/api/v1/query/cmakeFiles-v1
-new file mode 100644
-index 0000000..e69de29
-diff --git a/cmake-build-debug/.cmake/api/v1/query/codemodel-v2 b/cmake-build-debug/.cmake/api/v1/query/codemodel-v2
-new file mode 100644
-index 0000000..e69de29
-diff --git a/cmake-build-debug/.cmake/api/v1/query/toolchains-v1 b/cmake-build-debug/.cmake/api/v1/query/toolchains-v1
-new file mode 100644
-index 0000000..e69de29
-diff --git a/python-bindings/CMakeLists.txt b/python-bindings/CMakeLists.txt
-index 5a8c381..fd1b7be 100644
---- a/python-bindings/CMakeLists.txt
-+++ b/python-bindings/CMakeLists.txt
-@@ -1,10 +1,9 @@
- 
- FetchContent_Declare(
-   pybind11
--  GIT_REPOSITORY https://github.com/pybind/pybind11.git
--  GIT_TAG        v2.6.2
-+  SOURCE_DIR @pybind11_src@
- )
--FetchContent_MakeAvailable(pybind11 relic)
-+FetchContent_MakeAvailable(pybind11)
- 
- pybind11_add_module(blspy ${CMAKE_CURRENT_SOURCE_DIR}/pythonbindings.cpp)
--target_link_libraries(blspy PRIVATE bls)
-+target_link_libraries(blspy PRIVATE relic bls)
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index e10cb8f..005d42f 100644
+index 3164f7f..1d74538 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
 @@ -14,8 +14,8 @@ target_include_directories(bls
@@ -93,8 +74,8 @@ index e10cb8f..005d42f 100644
      $<$<BOOL:${GMP_FOUND}>:${GMP_INCLUDES}>
 -    ${relic_SOURCE_DIR}/include
 -    ${relic_BINARY_DIR}/include
-+        @relic@/include/relic
-+        @relic@/lib
++    @relic@/include/relic
++    @relic@/lib
  )
  
  target_compile_definitions(bls
