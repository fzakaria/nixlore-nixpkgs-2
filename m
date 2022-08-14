From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] working 1.0.6
Date: Sun, 14 Aug 2022 13:37:53 +0000
Message-ID: <186658.patch.5138758fc199@nixpkgs.nixlore.dev>
In-Reply-To: <186658@nixpkgs.nixlore.dev>
References: <186658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186658/commits/5138758fc19949287d607f25d485af0add0b44f1
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bladebit/default.nix          | 17 ++++--
 .../blockchains/bladebit/find_bls.patch       | 42 +++++++------
 .../blockchains/bladebit/patch_bls.patch      | 36 -----------
 .../libraries/bls-signatures/default.nix      |  8 +--
 .../dont_fetch_dependencies.patch             | 61 ++++++++++---------
 .../libraries/chia-relic/default.nix          |  7 +++
 6 files changed, 73 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/bladebit/patch_bls.patch

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
index e6b9c5a81eba..f57dd61598da 100644
--- a/pkgs/applications/blockchains/bladebit/default.nix
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , stdenv, git
-, cmake , numactl, bls-signatures, chia-relic
+, cmake , numactl, bls-signatures, chia-relic, gmp, libsodium
 , substituteAll
 }:
 
@@ -22,23 +22,28 @@ stdenv.mkDerivation {
     # prevent CMake from trying to get libraries on the Internet
     (substituteAll {
         src = ./find_bls.patch;
+        inherit gmp;
+        gmpdev = gmp.dev;
         bls = bls-signatures;
         relic = chia-relic;
+        sodium = libsodium;
       })
   ];
 
-  nativeBuildInputs = [ cmake numactl git ];
+  nativeBuildInputs = [ cmake numactl gmp gmp.dev libsodium chia-relic];
+
+  buildPhase = ''
+    cmake . -DBUILD_BLADEBIT_TESTS=false
+    cmake --build . --target bladebit --config Release -j10
+  '';
 
   installPhase = ''
     runHook preInstall
-
     install -D -m 755 bladebit $out/bin/bladebit
-    echo test
-
     runHook postInstall
   '';
 
-  CXXFLAGS = "-O3 -fmax-errors=1";
+  enableParallelBuilding = true;
   cmakeFlags = [
     "-DBUILD_BLADEBIT_TESTS=false"
   ];
diff --git a/pkgs/applications/blockchains/bladebit/find_bls.patch b/pkgs/applications/blockchains/bladebit/find_bls.patch
index ffa66f9df0d0..6bcc8bd13431 100644
--- a/pkgs/applications/blockchains/bladebit/find_bls.patch
+++ b/pkgs/applications/blockchains/bladebit/find_bls.patch
@@ -9,7 +9,7 @@ index 76391d1..21f14bf 100644
 +
 +.idea/
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a802237..b24f1b3 100644
+index a802237..3adb4fb 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -14,6 +14,7 @@ endif()
@@ -20,22 +20,24 @@ index a802237..b24f1b3 100644
  
  project(bladebit C CXX ASM)
  
-@@ -39,20 +40,17 @@ set(platform_libs)
- # BLS
- include(FetchContent)
+@@ -36,23 +37,11 @@ set(CMAKE_MODULE_PATH
+ #
+ set(platform_libs)
  
+-# BLS
+-include(FetchContent)
+-
 -FetchContent_Declare(
 -  bls
 -  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
 -  GIT_TAG        1.0.10
 -)
- 
- set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
- set(BUILD_BLS_TESTS "0" CACHE STRING "")
- set(BUILD_BLS_BENCHMARKS "0" CACHE STRING "")
+-
+-set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
+-set(BUILD_BLS_TESTS "0" CACHE STRING "")
+-set(BUILD_BLS_BENCHMARKS "0" CACHE STRING "")
 -FetchContent_MakeAvailable(bls)
-+
- 
+-
  # Threads
  find_package(Threads REQUIRED)
  
@@ -44,7 +46,7 @@ index a802237..b24f1b3 100644
  # NUMA
  if(${CMAKE_SYSTEM_NAME} MATCHES "Linux")
      find_package(NUMA REQUIRED)
-@@ -61,9 +59,11 @@ endif()
+@@ -61,9 +50,11 @@ endif()
  
  # Catch
  # TODO: Add configuration var to disable this
@@ -59,26 +61,26 @@ index a802237..b24f1b3 100644
  
  
  # Config
-@@ -196,15 +196,15 @@ if("${CMAKE_CXX_COMPILER_ID}" STREQUAL "MSVC")
+@@ -196,15 +187,15 @@ if("${CMAKE_CXX_COMPILER_ID}" STREQUAL "MSVC")
  
      # Dependency config
      target_compile_options(bls     PRIVATE /MP)
 -    target_compile_options(relic_s PRIVATE /MP)
-+    target_compile_options(relic   PRIVATE /MP)
++    target_compile_options(relic_s   PRIVATE /MP)
      target_compile_options(sodium  PRIVATE /MP)
  
      target_compile_options(bls     PRIVATE $<$<CONFIG:Release>:/MT>)
 -    target_compile_options(relic_s PRIVATE $<$<CONFIG:Release>:/MT>)
-+    target_compile_options(relic   PRIVATE $<$<CONFIG:Release>:/MT>)
++    target_compile_options(relic_s   PRIVATE $<$<CONFIG:Release>:/MT>)
      target_compile_options(sodium  PRIVATE $<$<CONFIG:Release>:/MT>)
  
      target_compile_options(bls     PRIVATE $<$<CONFIG:Debug>:/MTd>)
 -    target_compile_options(relic_s PRIVATE $<$<CONFIG:Debug>:/MTd>)
-+    target_compile_options(relic   PRIVATE $<$<CONFIG:Debug>:/MTd>)
++    target_compile_options(relic_s   PRIVATE $<$<CONFIG:Debug>:/MTd>)
      target_compile_options(sodium  PRIVATE $<$<CONFIG:Debug>:/MTd>)
      
  else()
-@@ -380,6 +380,7 @@ set(bb_include_dirs
+@@ -380,6 +371,7 @@ set(bb_include_dirs
  #     target_include_directories(${tgt} PRIVATE ${bb_include_dirs})
  # endmacro()
  
@@ -86,18 +88,18 @@ index a802237..b24f1b3 100644
  # BladeBit
  add_library(lib_bladebit ${bb_sources} ${bb_headers} src/plotdisk/k32/FpMatchBounded.inl src/plotdisk/k32/F1Bounded.inl)
  
-@@ -387,8 +388,8 @@ set_target_properties(lib_bladebit PROPERTIES
+@@ -387,8 +379,8 @@ set_target_properties(lib_bladebit PROPERTIES
          OUTPUT_NAME bladebit
          MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>"
  )
 -target_link_libraries(lib_bladebit PUBLIC Threads::Threads bls ${platform_libs})
 -target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs})
-+target_link_libraries(lib_bladebit PUBLIC Threads::Threads @relic@/lib/lib_relic_s.a @bls@/lib/libbls.a ${platform_libs})
-+target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs} @bls@/include/chiabls @relic@/include/relic)
++target_link_libraries(lib_bladebit PUBLIC Threads::Threads @gmp@/lib/libgmp.so  @bls@/lib/libbls.a @relic@/lib/librelic_s.a @sodium@/lib/libsodium.so ${platform_libs})
++target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs} @gmpdev@/include/ @relic@/include/relic @bls@/include/chiabls)
  
  target_compile_options(lib_bladebit PUBLIC $<$<CONFIG:Release>:${c_opts} ${release_c_opts}>)
  target_compile_options(lib_bladebit PUBLIC $<$<CONFIG:Debug>:${c_opts} ${debug_c_opts}>)
-@@ -415,11 +416,13 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
+@@ -415,11 +407,13 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
  # target_link_libraries(plot_tool PRIVATE lib_bladebit)
  
  # Tests
diff --git a/pkgs/applications/blockchains/bladebit/patch_bls.patch b/pkgs/applications/blockchains/bladebit/patch_bls.patch
deleted file mode 100644
index 23b28a498be2..000000000000
--- a/pkgs/applications/blockchains/bladebit/patch_bls.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7922652..33b6d52 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -31,29 +31,16 @@ set(CMAKE_MODULE_PATH
- include(FetchContent)
- 
- FetchContent_Declare(Sodium
--  GIT_REPOSITORY https://github.com/AmineKhaldi/libsodium-cmake.git
--  # Latest commit at the moment this was added here
--  # Anchored to libsodium v1.0.18
--  GIT_TAG f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65
-+  SOURCE_DIR @sodium@
- )
- set(SODIUM_PCH "on" CACHE STRING "")
- set(SODIUM_DISABLE_TESTS "on" CACHE STRING "")
- set(SODIUM_CHIA_MINIMAL "on" CACHE STRING "")
- FetchContent_MakeAvailable(Sodium)
- 
--if (DEFINED ENV{RELIC_MAIN})
--  set(RELIC_GIT_TAG "origin/main")
--else ()
--  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
--  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
--endif ()
--
--message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
--
- FetchContent_Declare(
-   relic
--  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
--  GIT_TAG ${RELIC_GIT_TAG}
-+  SOURCE_DIR @relic@
- )
- 
- # Relic related options
diff --git a/pkgs/development/libraries/bls-signatures/default.nix b/pkgs/development/libraries/bls-signatures/default.nix
index da86ed74a9a9..e5541ab31f5f 100644
--- a/pkgs/development/libraries/bls-signatures/default.nix
+++ b/pkgs/development/libraries/bls-signatures/default.nix
@@ -3,8 +3,6 @@
 , stdenv
 , cmake, gmp, libsodium, chia-relic
 , substituteAll
-, python310
-, python3Packages
 }:
 
 stdenv.mkDerivation {
@@ -23,7 +21,6 @@ patches = [
     # prevent CMake from trying to get libraries on the Internet
     (substituteAll {
       src = ./dont_fetch_dependencies.patch;
-      pybind11_src = python3Packages.pybind11.src;
       relic = chia-relic;
       sodium = libsodium;
     })
@@ -32,11 +29,10 @@ patches = [
 
   nativeBuildInputs = [ cmake gmp chia-relic ];
 
-  buildInputs = [ libsodium python310 ];
+  buildInputs = [ libsodium ];
 
-  CXXFLAGS = "-O3 -fmax-errors=1";
+  enableParallelBuilding = true;
   cmakeFlags = [
-    "-DARITH=easy"
     "-DBUILD_BLS_TESTS=false"
     "-DBUILD_BLS_BENCHMARKS=false"
     "-DBUILD_BLS_PYTHON_BINDINGS=false"
diff --git a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
index 50beb4baacb9..eaaff70fe2d2 100644
--- a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
+++ b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
@@ -1,5 +1,5 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 6922167..047d812 100644
+index 6922167..269ff1e 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -30,33 +30,9 @@ set(CMAKE_MODULE_PATH
@@ -36,7 +36,15 @@ index 6922167..047d812 100644
  
  set(STBIN TRUE)
  find_package(gmp)
-@@ -129,8 +105,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
+@@ -120,7 +96,6 @@ set(FP_PMERS "off" CACHE STRING "")
+ set(FPX_METHD "INTEG;INTEG;LAZYR" CACHE STRING "")
+ set(EP_PLAIN "off" CACHE STRING "")
+ set(EP_SUPER "off" CACHE STRING "")
+-# Disable relic tests and benchmarks
+ set(TESTS "0" CACHE STRING "Relic - Number of times each test is ran")
+ set(BENCH "0" CACHE STRING "Relic - Number of times each benchmark is ran")
+ 
+@@ -129,8 +104,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
  set(PP_EXT "LAZYR" CACHE STRING "")
  set(PP_METHD "LAZYR;OATEP" CACHE STRING "")
  
@@ -45,11 +53,23 @@ index 6922167..047d812 100644
  add_subdirectory(src)
  
  if(EMSCRIPTEN)
+diff --git a/cmake-build-debug/.cmake/api/v1/query/cache-v2 b/cmake-build-debug/.cmake/api/v1/query/cache-v2
+new file mode 100644
+index 0000000..e69de29
+diff --git a/cmake-build-debug/.cmake/api/v1/query/cmakeFiles-v1 b/cmake-build-debug/.cmake/api/v1/query/cmakeFiles-v1
+new file mode 100644
+index 0000000..e69de29
+diff --git a/cmake-build-debug/.cmake/api/v1/query/codemodel-v2 b/cmake-build-debug/.cmake/api/v1/query/codemodel-v2
+new file mode 100644
+index 0000000..e69de29
+diff --git a/cmake-build-debug/.cmake/api/v1/query/toolchains-v1 b/cmake-build-debug/.cmake/api/v1/query/toolchains-v1
+new file mode 100644
+index 0000000..e69de29
 diff --git a/python-bindings/CMakeLists.txt b/python-bindings/CMakeLists.txt
-index 5a8c381..7d0e3cf 100644
+index 5a8c381..fd1b7be 100644
 --- a/python-bindings/CMakeLists.txt
 +++ b/python-bindings/CMakeLists.txt
-@@ -1,10 +1,15 @@
+@@ -1,10 +1,9 @@
  
  FetchContent_Declare(
    pybind11
@@ -59,52 +79,33 @@ index 5a8c381..7d0e3cf 100644
  )
 -FetchContent_MakeAvailable(pybind11 relic)
 +FetchContent_MakeAvailable(pybind11)
-+
-+add_library(relic STATIC IMPORTED GLOBAL)
-+set_target_properties(relic PROPERTIES
-+        LINKER_LANGUAGE CXX
-+        IMPORTED_LOCATION "@relic@/lib/lib_relic_s.a"
-+        )
  
  pybind11_add_module(blspy ${CMAKE_CURRENT_SOURCE_DIR}/pythonbindings.cpp)
 -target_link_libraries(blspy PRIVATE bls)
 +target_link_libraries(blspy PRIVATE relic bls)
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index e10cb8f..050dff2 100644
+index e10cb8f..005d42f 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -10,12 +10,17 @@ add_library(bls
-   ${CMAKE_CURRENT_SOURCE_DIR}/schemes.cpp
- )
- 
-+add_library(relic STATIC IMPORTED GLOBAL)
-+set_target_properties(relic PROPERTIES
-+    LINKER_LANGUAGE CXX
-+    IMPORTED_LOCATION "@relic@/lib/lib_relic_s.a"
-+)
-+
- target_include_directories(bls
+@@ -14,8 +14,8 @@ target_include_directories(bls
    PUBLIC
      ${CMAKE_CURRENT_SOURCE_DIR}
-+    @relic@/include/relic
      $<$<BOOL:${GMP_FOUND}>:${GMP_INCLUDES}>
 -    ${relic_SOURCE_DIR}/include
 -    ${relic_BINARY_DIR}/include
++        @relic@/include/relic
++        @relic@/lib
  )
  
  target_compile_definitions(bls
-@@ -25,12 +30,11 @@ target_compile_definitions(bls
- 
- target_link_libraries(bls
-   PUBLIC
--    relic_s
-+    relic
+@@ -29,8 +29,8 @@ target_link_libraries(bls
      sodium
  )
  
 -install(DIRECTORY ${relic_SOURCE_DIR}/include/ DESTINATION include/chiabls)
 -install(DIRECTORY ${relic_BINARY_DIR}/include/ DESTINATION include/chiabls)
-+install(DIRECTORY @relic@/include/ DESTINATION include/chiabls)
++install(DIRECTORY @relic@/include/relic DESTINATION include/chiabls)
++install(DIRECTORY @relic@/lib DESTINATION include/chiabls)
  install(FILES ${HEADERS} DESTINATION include/chiabls)
  install(FILES $<TARGET_FILE:bls> DESTINATION lib)
  
diff --git a/pkgs/development/libraries/chia-relic/default.nix b/pkgs/development/libraries/chia-relic/default.nix
index fe4893bd939d..8fb46823b37e 100644
--- a/pkgs/development/libraries/chia-relic/default.nix
+++ b/pkgs/development/libraries/chia-relic/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation {
   pname = "relic";
   version = "0.5.0";
 
+
+
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "relic";
@@ -19,6 +21,11 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake gmp ];
 
+  enableParallelBuilding = true;
+  cmakeFlags = [
+    "-DARITH=gmp"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/Chia-Network/relic";
     description = "RELIC is a modern research-oriented cryptographic meta-toolkit with emphasis on efficiency and flexibility. RELIC can be used to build efficient and usable cryptographic toolkits tailored for specific security levels and algorithmic choices.";
