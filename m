From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Checkpoint
Date: Sun, 14 Aug 2022 13:37:52 +0000
Message-ID: <186658.patch.a986d53e7620@nixpkgs.nixlore.dev>
In-Reply-To: <186658@nixpkgs.nixlore.dev>
References: <186658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186658/commits/a986d53e7620aa52dd7810dd72e3ff9f3cfabed3
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bladebit/default.nix          | 40 +-------
 .../blockchains/bladebit/find_bls.patch       | 94 ++++++++++++++++---
 .../libraries/bls-signatures/default.nix      |  7 +-
 .../dont_fetch_dependencies.patch             | 56 ++++++-----
 4 files changed, 123 insertions(+), 74 deletions(-)

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
index c1337ab3b0a9..e6b9c5a81eba 100644
--- a/pkgs/applications/blockchains/bladebit/default.nix
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -1,39 +1,10 @@
 { lib
 , fetchFromGitHub
 , stdenv, git
-, cmake , numactl, libsodium
+, cmake , numactl, bls-signatures, chia-relic
 , substituteAll
 }:
 
-let
-  bls = fetchFromGitHub {
-    owner = "Chia-Network";
-    repo = "bls-signatures";
-    rev = "1.0.14";
-    sha256 = "sha256-nUBvjCjhQ6GSO8GBZ0oFAGWoR+lclk/vgu2uJRzhYNw=";
-    fetchSubmodules = true;
-  };
-
-    sodium = fetchFromGitHub {
-      owner = "AmineKhaldi";
-      repo = "libsodium-cmake";
-      rev = "f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65"; # pinned by upstream
-      sha256 = "sha256-lGz7o6DQVAuEc7yTp8bYS2kwjzHwGaNjugDi1ruRJOA=";
-      fetchSubmodules = true;
-    };
-
-  relic = fetchFromGitHub {
-    owner = "Chia-Network";
-    repo = "relic";
-    rev = "1d98e5abf3ca5b14fd729bd5bcced88ea70ecfd7";
-    hash = "sha256-IfTD8DvTEXeLUoKe4Ejafb+PEJW5DV/VXRYuutwGQHU=";
-    patches = [(substituteAll {
-           src = ./patch_bls.patch;
-           inherit sodium;
-           inherit relic;
-        })];
-  };
-in
 stdenv.mkDerivation {
   pname = "bladebit";
   version = "2.0.0-alpha2";
@@ -51,19 +22,18 @@ stdenv.mkDerivation {
     # prevent CMake from trying to get libraries on the Internet
     (substituteAll {
         src = ./find_bls.patch;
-        inherit bls;
+        bls = bls-signatures;
+        relic = chia-relic;
       })
-
   ];
 
-  nativeBuildInputs = [ cmake numactl git sodium ];
-
-  buildInputs = [ libsodium ];
+  nativeBuildInputs = [ cmake numactl git ];
 
   installPhase = ''
     runHook preInstall
 
     install -D -m 755 bladebit $out/bin/bladebit
+    echo test
 
     runHook postInstall
   '';
diff --git a/pkgs/applications/blockchains/bladebit/find_bls.patch b/pkgs/applications/blockchains/bladebit/find_bls.patch
index 54d48b37588d..ffa66f9df0d0 100644
--- a/pkgs/applications/blockchains/bladebit/find_bls.patch
+++ b/pkgs/applications/blockchains/bladebit/find_bls.patch
@@ -1,33 +1,103 @@
+diff --git a/.gitignore b/.gitignore
+index 76391d1..21f14bf 100644
+--- a/.gitignore
++++ b/.gitignore
+@@ -19,3 +19,5 @@ park*_hash.txt
+ lib/*
+ build*/
+ cmake-build*/
++
++.idea/
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a802237..86414da 100644
+index a802237..b24f1b3 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -41,10 +41,10 @@ include(FetchContent)
+@@ -14,6 +14,7 @@ endif()
  
- FetchContent_Declare(
-   bls
+ set(CMAKE_OSX_DEPLOYMENT_TARGET "10.14" CACHE STRING "macOS minimum supported version.")
+ set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>" CACHE STRING "MSVC Runtime Library")
++set(BUILD_BLADEBIT_TESTS "1" CACHE STRING "")
+ 
+ project(bladebit C CXX ASM)
+ 
+@@ -39,20 +40,17 @@ set(platform_libs)
+ # BLS
+ include(FetchContent)
+ 
+-FetchContent_Declare(
+-  bls
 -  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
 -  GIT_TAG        1.0.10
-+  SOURCE_DIR @bls@
- )
+-)
  
-+set(BUILD_BLADEBIT_TESTS "1" CACHE STRING "")
  set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
  set(BUILD_BLS_TESTS "0" CACHE STRING "")
  set(BUILD_BLS_BENCHMARKS "0" CACHE STRING "")
-@@ -61,9 +61,11 @@ endif()
+-FetchContent_MakeAvailable(bls)
++
+ 
+ # Threads
+ find_package(Threads REQUIRED)
+ 
++
++
+ # NUMA
+ if(${CMAKE_SYSTEM_NAME} MATCHES "Linux")
+     find_package(NUMA REQUIRED)
+@@ -61,9 +59,11 @@ endif()
  
  # Catch
  # TODO: Add configuration var to disable this
+-include(cmake_modules/FindCatch2.cmake)
+-set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+-set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
 +if(BUILD_BLADEBIT_TESTS)
- include(cmake_modules/FindCatch2.cmake)
- set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
- set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
++    include(cmake_modules/FindCatch2.cmake)
++    set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
++    set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
 +endif()
  
  
  # Config
-@@ -415,11 +417,13 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
+@@ -196,15 +196,15 @@ if("${CMAKE_CXX_COMPILER_ID}" STREQUAL "MSVC")
+ 
+     # Dependency config
+     target_compile_options(bls     PRIVATE /MP)
+-    target_compile_options(relic_s PRIVATE /MP)
++    target_compile_options(relic   PRIVATE /MP)
+     target_compile_options(sodium  PRIVATE /MP)
+ 
+     target_compile_options(bls     PRIVATE $<$<CONFIG:Release>:/MT>)
+-    target_compile_options(relic_s PRIVATE $<$<CONFIG:Release>:/MT>)
++    target_compile_options(relic   PRIVATE $<$<CONFIG:Release>:/MT>)
+     target_compile_options(sodium  PRIVATE $<$<CONFIG:Release>:/MT>)
+ 
+     target_compile_options(bls     PRIVATE $<$<CONFIG:Debug>:/MTd>)
+-    target_compile_options(relic_s PRIVATE $<$<CONFIG:Debug>:/MTd>)
++    target_compile_options(relic   PRIVATE $<$<CONFIG:Debug>:/MTd>)
+     target_compile_options(sodium  PRIVATE $<$<CONFIG:Debug>:/MTd>)
+     
+ else()
+@@ -380,6 +380,7 @@ set(bb_include_dirs
+ #     target_include_directories(${tgt} PRIVATE ${bb_include_dirs})
+ # endmacro()
+ 
++
+ # BladeBit
+ add_library(lib_bladebit ${bb_sources} ${bb_headers} src/plotdisk/k32/FpMatchBounded.inl src/plotdisk/k32/F1Bounded.inl)
+ 
+@@ -387,8 +388,8 @@ set_target_properties(lib_bladebit PROPERTIES
+         OUTPUT_NAME bladebit
+         MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>"
+ )
+-target_link_libraries(lib_bladebit PUBLIC Threads::Threads bls ${platform_libs})
+-target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs})
++target_link_libraries(lib_bladebit PUBLIC Threads::Threads @relic@/lib/lib_relic_s.a @bls@/lib/libbls.a ${platform_libs})
++target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs} @bls@/include/chiabls @relic@/include/relic)
+ 
+ target_compile_options(lib_bladebit PUBLIC $<$<CONFIG:Release>:${c_opts} ${release_c_opts}>)
+ target_compile_options(lib_bladebit PUBLIC $<$<CONFIG:Debug>:${c_opts} ${debug_c_opts}>)
+@@ -415,11 +416,13 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
  # target_link_libraries(plot_tool PRIVATE lib_bladebit)
  
  # Tests
diff --git a/pkgs/development/libraries/bls-signatures/default.nix b/pkgs/development/libraries/bls-signatures/default.nix
index 3caa67e83a7b..da86ed74a9a9 100644
--- a/pkgs/development/libraries/bls-signatures/default.nix
+++ b/pkgs/development/libraries/bls-signatures/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "bls-signatures";
-  version = "1.0.14";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "bls-signatures";
-    rev = "1.0.14";
-    sha256 = "sha256-nUBvjCjhQ6GSO8GBZ0oFAGWoR+lclk/vgu2uJRzhYNw=";
+    rev = "1.0.6";
+    sha256 = "sha256-viP9IcYXg4BGndvildVZXICMrTtMmNyezc2Sbu/oZyk=";
     fetchSubmodules = true;
   };
 
@@ -39,6 +39,7 @@ patches = [
     "-DARITH=easy"
     "-DBUILD_BLS_TESTS=false"
     "-DBUILD_BLS_BENCHMARKS=false"
+    "-DBUILD_BLS_PYTHON_BINDINGS=false"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
index c7c731dcd8db..50beb4baacb9 100644
--- a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
+++ b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7922652..d666b7b 100644
+index 6922167..047d812 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -30,31 +30,10 @@ set(CMAKE_MODULE_PATH
+@@ -30,33 +30,9 @@ set(CMAKE_MODULE_PATH
  
  include(FetchContent)
  
@@ -21,9 +21,9 @@ index 7922652..d666b7b 100644
 -  set(RELIC_GIT_TAG "origin/main")
 -else ()
 -  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
--  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
+-  set(RELIC_GIT_TAG "1d98e5abf3ca5b14fd729bd5bcced88ea70ecfd7")
 -endif ()
- 
+-
 -message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
 -
 -FetchContent_Declare(
@@ -31,10 +31,12 @@ index 7922652..d666b7b 100644
 -  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
 -  GIT_TAG ${RELIC_GIT_TAG}
 -)
+-
+-# Relic related options
  
- # Relic related options
- 
-@@ -128,8 +107,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
+ set(STBIN TRUE)
+ find_package(gmp)
+@@ -129,8 +105,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
  set(PP_EXT "LAZYR" CACHE STRING "")
  set(PP_METHD "LAZYR;OATEP" CACHE STRING "")
  
@@ -44,10 +46,10 @@ index 7922652..d666b7b 100644
  
  if(EMSCRIPTEN)
 diff --git a/python-bindings/CMakeLists.txt b/python-bindings/CMakeLists.txt
-index 5a8c381..546cdb0 100644
+index 5a8c381..7d0e3cf 100644
 --- a/python-bindings/CMakeLists.txt
 +++ b/python-bindings/CMakeLists.txt
-@@ -1,10 +1,9 @@
+@@ -1,10 +1,15 @@
  
  FetchContent_Declare(
    pybind11
@@ -57,21 +59,29 @@ index 5a8c381..546cdb0 100644
  )
 -FetchContent_MakeAvailable(pybind11 relic)
 +FetchContent_MakeAvailable(pybind11)
++
++add_library(relic STATIC IMPORTED GLOBAL)
++set_target_properties(relic PROPERTIES
++        LINKER_LANGUAGE CXX
++        IMPORTED_LOCATION "@relic@/lib/lib_relic_s.a"
++        )
  
  pybind11_add_module(blspy ${CMAKE_CURRENT_SOURCE_DIR}/pythonbindings.cpp)
- target_link_libraries(blspy PRIVATE bls)
+-target_link_libraries(blspy PRIVATE bls)
++target_link_libraries(blspy PRIVATE relic bls)
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 3164f7f..610b040 100644
+index e10cb8f..050dff2 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -10,12 +10,16 @@ add_library(bls
+@@ -10,12 +10,17 @@ add_library(bls
    ${CMAKE_CURRENT_SOURCE_DIR}/schemes.cpp
  )
  
-+include_directories(@relic@)
-+include_directories(@sodium@)
-+find_package(relic CONFIG REQUIRED)
-+find_package(sodium)
++add_library(relic STATIC IMPORTED GLOBAL)
++set_target_properties(relic PROPERTIES
++    LINKER_LANGUAGE CXX
++    IMPORTED_LOCATION "@relic@/lib/lib_relic_s.a"
++)
 +
  target_include_directories(bls
    PUBLIC
@@ -83,16 +93,14 @@ index 3164f7f..610b040 100644
  )
  
  target_compile_definitions(bls
-@@ -23,14 +27,9 @@ target_compile_definitions(bls
-     BLSALLOC_SODIUM=1
- )
+@@ -25,12 +30,11 @@ target_compile_definitions(bls
  
--target_link_libraries(bls
--  PUBLIC
+ target_link_libraries(bls
+   PUBLIC
 -    relic_s
--    sodium
--)
-+target_link_libraries(bls)
++    relic
+     sodium
+ )
  
 -install(DIRECTORY ${relic_SOURCE_DIR}/include/ DESTINATION include/chiabls)
 -install(DIRECTORY ${relic_BINARY_DIR}/include/ DESTINATION include/chiabls)
