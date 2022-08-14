From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Checkpoint
Date: Sun, 14 Aug 2022 13:37:51 +0000
Message-ID: <186658.patch.fba0d92f55fe@nixpkgs.nixlore.dev>
In-Reply-To: <186658@nixpkgs.nixlore.dev>
References: <186658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186658/commits/fba0d92f55fe5a0ea1e33f084581f8e69ac1572d
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bladebit/default.nix          | 59 ++++++++----
 .../blockchains/bladebit/find_bls.patch       | 51 ++++++----
 .../blockchains/bladebit/patch_bls.patch      | 36 ++++++++
 .../libraries/bls-signatures/default.nix      | 25 ++---
 .../dont_fetch_dependencies.patch             | 92 ++++++++++++++++---
 .../libraries/chia-relic/default.nix          | 29 ++++++
 .../chia-relic/dont_fetch_dependencies.patch  | 36 ++++++++
 .../libraries/libsodium-cmake/default.nix     | 40 ++++++++
 .../libsodium-cmake/dont_configure.patch      | 15 +++
 pkgs/top-level/all-packages.nix               |  7 +-
 10 files changed, 327 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/applications/blockchains/bladebit/patch_bls.patch
 create mode 100644 pkgs/development/libraries/chia-relic/default.nix
 create mode 100644 pkgs/development/libraries/chia-relic/dont_fetch_dependencies.patch
 create mode 100644 pkgs/development/libraries/libsodium-cmake/default.nix
 create mode 100644 pkgs/development/libraries/libsodium-cmake/dont_configure.patch

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
index f7417382d19a..c1337ab3b0a9 100644
--- a/pkgs/applications/blockchains/bladebit/default.nix
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -1,10 +1,39 @@
 { lib
 , fetchFromGitHub
-, stdenv
-, cmake , numactl, bls-signatures
+, stdenv, git
+, cmake , numactl, libsodium
 , substituteAll
 }:
 
+let
+  bls = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = "bls-signatures";
+    rev = "1.0.14";
+    sha256 = "sha256-nUBvjCjhQ6GSO8GBZ0oFAGWoR+lclk/vgu2uJRzhYNw=";
+    fetchSubmodules = true;
+  };
+
+    sodium = fetchFromGitHub {
+      owner = "AmineKhaldi";
+      repo = "libsodium-cmake";
+      rev = "f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65"; # pinned by upstream
+      sha256 = "sha256-lGz7o6DQVAuEc7yTp8bYS2kwjzHwGaNjugDi1ruRJOA=";
+      fetchSubmodules = true;
+    };
+
+  relic = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = "relic";
+    rev = "1d98e5abf3ca5b14fd729bd5bcced88ea70ecfd7";
+    hash = "sha256-IfTD8DvTEXeLUoKe4Ejafb+PEJW5DV/VXRYuutwGQHU=";
+    patches = [(substituteAll {
+           src = ./patch_bls.patch;
+           inherit sodium;
+           inherit relic;
+        })];
+  };
+in
 stdenv.mkDerivation {
   pname = "bladebit";
   version = "2.0.0-alpha2";
@@ -12,7 +41,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "bladebit";
-    rev = "904003341e78edc7554be13d2d9c91b5aaf03d26";
+    rev = "v2.0.0-alpha2";
     sha256 = "sha256-xEzOmeXvTa6emzlWCs8rgAY8JMxOHeRBqmaOFh2rzGc=";
     fetchSubmodules = true;
   };
@@ -20,23 +49,16 @@ stdenv.mkDerivation {
   patchFlags = [ "--binary" ];
   patches = [
     # prevent CMake from trying to get libraries on the Internet
-    ./find_bls.patch
-  ];
-
-  nativeBuildInputs = [ cmake numactl ];
+    (substituteAll {
+        src = ./find_bls.patch;
+        inherit bls;
+      })
 
-  buildInputs = [
-    bls-signatures
   ];
 
+  nativeBuildInputs = [ cmake numactl git sodium ];
 
-  CXXFLAGS = "-O3 -fmax-errors=1";
-    cmakeFlags = [
-      "-DARITH=easy"
-      "-DBUILD_BLS_PYTHON_BINDINGS=false"
-      "-DBUILD_BLS_TESTS=false"
-      "-DBUILD_BLS_BENCHMARKS=false"
-    ];
+  buildInputs = [ libsodium ];
 
   installPhase = ''
     runHook preInstall
@@ -46,6 +68,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  CXXFLAGS = "-O3 -fmax-errors=1";
+  cmakeFlags = [
+    "-DBUILD_BLADEBIT_TESTS=false"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/Chia-Network/bladebit";
     description = "BladeBit - Fast Chia (XCH) k32-only Plotter";
diff --git a/pkgs/applications/blockchains/bladebit/find_bls.patch b/pkgs/applications/blockchains/bladebit/find_bls.patch
index b9ba3df6a6d1..54d48b37588d 100644
--- a/pkgs/applications/blockchains/bladebit/find_bls.patch
+++ b/pkgs/applications/blockchains/bladebit/find_bls.patch
@@ -1,24 +1,43 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 66cc8a4..0358f9b 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -37,18 +37,11 @@ set(CMAKE_MODULE_PATH
- set(platform_libs)
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a802237..86414da 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -41,10 +41,10 @@ include(FetchContent)
  
- # BLS
--include(FetchContent)
--
--FetchContent_Declare(
--  bls
+ FetchContent_Declare(
+   bls
 -  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
 -  GIT_TAG        1.0.10
--)
-+find_library(bls NAMES bls-signatures)
++  SOURCE_DIR @bls@
+ )
  
++set(BUILD_BLADEBIT_TESTS "1" CACHE STRING "")
  set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
  set(BUILD_BLS_TESTS "0" CACHE STRING "")
  set(BUILD_BLS_BENCHMARKS "0" CACHE STRING "")
--FetchContent_MakeAvailable(bls)
+@@ -61,9 +61,11 @@ endif()
  
- # Threads
- find_package(Threads REQUIRED)
+ # Catch
+ # TODO: Add configuration var to disable this
++if(BUILD_BLADEBIT_TESTS)
+ include(cmake_modules/FindCatch2.cmake)
+ set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+ set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
++endif()
+ 
+ 
+ # Config
+@@ -415,11 +417,13 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
+ # target_link_libraries(plot_tool PRIVATE lib_bladebit)
+ 
+ # Tests
++if(BUILD_BLADEBIT_TESTS)
+ add_executable(tests ${src_tests} ${bb_headers})
+ target_compile_options(tests PUBLIC $<$<CONFIG:Release>:${c_opts} ${release_c_opts} ${tests_c_opts}>)
+ target_compile_options(tests PUBLIC $<$<CONFIG:Debug>:${c_opts} ${debug_c_opts} ${tests_c_opts}>)
+ set_target_properties(tests PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+ target_link_libraries(tests PRIVATE lib_bladebit Catch2::Catch2WithMain)
++endif()
+ 
+ # Pretty source view for IDE projects
+ source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR}/src 
diff --git a/pkgs/applications/blockchains/bladebit/patch_bls.patch b/pkgs/applications/blockchains/bladebit/patch_bls.patch
new file mode 100644
index 000000000000..23b28a498be2
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/patch_bls.patch
@@ -0,0 +1,36 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7922652..33b6d52 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -31,29 +31,16 @@ set(CMAKE_MODULE_PATH
+ include(FetchContent)
+ 
+ FetchContent_Declare(Sodium
+-  GIT_REPOSITORY https://github.com/AmineKhaldi/libsodium-cmake.git
+-  # Latest commit at the moment this was added here
+-  # Anchored to libsodium v1.0.18
+-  GIT_TAG f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65
++  SOURCE_DIR @sodium@
+ )
+ set(SODIUM_PCH "on" CACHE STRING "")
+ set(SODIUM_DISABLE_TESTS "on" CACHE STRING "")
+ set(SODIUM_CHIA_MINIMAL "on" CACHE STRING "")
+ FetchContent_MakeAvailable(Sodium)
+ 
+-if (DEFINED ENV{RELIC_MAIN})
+-  set(RELIC_GIT_TAG "origin/main")
+-else ()
+-  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
+-  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
+-endif ()
+-
+-message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
+-
+ FetchContent_Declare(
+   relic
+-  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
+-  GIT_TAG ${RELIC_GIT_TAG}
++  SOURCE_DIR @relic@
+ )
+ 
+ # Relic related options
diff --git a/pkgs/development/libraries/bls-signatures/default.nix b/pkgs/development/libraries/bls-signatures/default.nix
index 6649121b6676..3caa67e83a7b 100644
--- a/pkgs/development/libraries/bls-signatures/default.nix
+++ b/pkgs/development/libraries/bls-signatures/default.nix
@@ -1,8 +1,10 @@
 { lib
 , fetchFromGitHub
 , stdenv
-, cmake, gmp, libsodium
+, cmake, gmp, libsodium, chia-relic
 , substituteAll
+, python310
+, python3Packages
 }:
 
 stdenv.mkDerivation {
@@ -21,31 +23,20 @@ patches = [
     # prevent CMake from trying to get libraries on the Internet
     (substituteAll {
       src = ./dont_fetch_dependencies.patch;
-      relic_src = fetchFromGitHub {
-        owner = "Chia-Network";
-        repo = "relic";
-        rev = "1d98e5abf3ca5b14fd729bd5bcced88ea70ecfd7";
-        hash = "sha256-IfTD8DvTEXeLUoKe4Ejafb+PEJW5DV/VXRYuutwGQHU=";
-      };
-      sodium_src = fetchFromGitHub {
-        owner = "AmineKhaldi";
-        repo = "libsodium-cmake";
-        rev = "f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65"; # pinned by upstream
-        sha256 = "sha256-lGz7o6DQVAuEc7yTp8bYS2kwjzHwGaNjugDi1ruRJOA=";
-        fetchSubmodules = true;
-      };
+      pybind11_src = python3Packages.pybind11.src;
+      relic = chia-relic;
+      sodium = libsodium;
     })
   ];
 
 
-  nativeBuildInputs = [ cmake gmp ];
+  nativeBuildInputs = [ cmake gmp chia-relic ];
 
-  buildInputs = [ libsodium ];
+  buildInputs = [ libsodium python310 ];
 
   CXXFLAGS = "-O3 -fmax-errors=1";
   cmakeFlags = [
     "-DARITH=easy"
-    "-DBUILD_BLS_PYTHON_BINDINGS=false"
     "-DBUILD_BLS_TESTS=false"
     "-DBUILD_BLS_BENCHMARKS=false"
   ];
diff --git a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
index 76008a523c56..c7c731dcd8db 100644
--- a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
+++ b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
@@ -1,36 +1,102 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7922652..a1519ae 100644
+index 7922652..d666b7b 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -31,29 +31,18 @@ set(CMAKE_MODULE_PATH
+@@ -30,31 +30,10 @@ set(CMAKE_MODULE_PATH
+ 
  include(FetchContent)
  
- FetchContent_Declare(Sodium
+-FetchContent_Declare(Sodium
 -  GIT_REPOSITORY https://github.com/AmineKhaldi/libsodium-cmake.git
 -  # Latest commit at the moment this was added here
 -  # Anchored to libsodium v1.0.18
 -  GIT_TAG f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65
-+  URL @sodium_src@
- )
+-)
  set(SODIUM_PCH "on" CACHE STRING "")
  set(SODIUM_DISABLE_TESTS "on" CACHE STRING "")
  set(SODIUM_CHIA_MINIMAL "on" CACHE STRING "")
- FetchContent_MakeAvailable(Sodium)
- 
+-FetchContent_MakeAvailable(Sodium)
+-
 -if (DEFINED ENV{RELIC_MAIN})
 -  set(RELIC_GIT_TAG "origin/main")
 -else ()
 -  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
 -  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
 -endif ()
--
- message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
  
- FetchContent_Declare(
-   relic
+-message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
+-
+-FetchContent_Declare(
+-  relic
 -  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
 -  GIT_TAG ${RELIC_GIT_TAG}
-+  SOURCE_DIR @relic_src@
- )
+-)
  
  # Relic related options
+ 
+@@ -128,8 +107,6 @@ set(QUIET "on" CACHE STRING "Relic - Build with printing disabled")
+ set(PP_EXT "LAZYR" CACHE STRING "")
+ set(PP_METHD "LAZYR;OATEP" CACHE STRING "")
+ 
+-FetchContent_MakeAvailable(relic)
+-
+ add_subdirectory(src)
+ 
+ if(EMSCRIPTEN)
+diff --git a/python-bindings/CMakeLists.txt b/python-bindings/CMakeLists.txt
+index 5a8c381..546cdb0 100644
+--- a/python-bindings/CMakeLists.txt
++++ b/python-bindings/CMakeLists.txt
+@@ -1,10 +1,9 @@
+ 
+ FetchContent_Declare(
+   pybind11
+-  GIT_REPOSITORY https://github.com/pybind/pybind11.git
+-  GIT_TAG        v2.6.2
++  SOURCE_DIR @pybind11_src@
+ )
+-FetchContent_MakeAvailable(pybind11 relic)
++FetchContent_MakeAvailable(pybind11)
+ 
+ pybind11_add_module(blspy ${CMAKE_CURRENT_SOURCE_DIR}/pythonbindings.cpp)
+ target_link_libraries(blspy PRIVATE bls)
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 3164f7f..610b040 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -10,12 +10,16 @@ add_library(bls
+   ${CMAKE_CURRENT_SOURCE_DIR}/schemes.cpp
+ )
+ 
++include_directories(@relic@)
++include_directories(@sodium@)
++find_package(relic CONFIG REQUIRED)
++find_package(sodium)
++
+ target_include_directories(bls
+   PUBLIC
+     ${CMAKE_CURRENT_SOURCE_DIR}
++    @relic@/include/relic
+     $<$<BOOL:${GMP_FOUND}>:${GMP_INCLUDES}>
+-    ${relic_SOURCE_DIR}/include
+-    ${relic_BINARY_DIR}/include
+ )
+ 
+ target_compile_definitions(bls
+@@ -23,14 +27,9 @@ target_compile_definitions(bls
+     BLSALLOC_SODIUM=1
+ )
+ 
+-target_link_libraries(bls
+-  PUBLIC
+-    relic_s
+-    sodium
+-)
++target_link_libraries(bls)
+ 
+-install(DIRECTORY ${relic_SOURCE_DIR}/include/ DESTINATION include/chiabls)
+-install(DIRECTORY ${relic_BINARY_DIR}/include/ DESTINATION include/chiabls)
++install(DIRECTORY @relic@/include/ DESTINATION include/chiabls)
+ install(FILES ${HEADERS} DESTINATION include/chiabls)
+ install(FILES $<TARGET_FILE:bls> DESTINATION lib)
+ 
diff --git a/pkgs/development/libraries/chia-relic/default.nix b/pkgs/development/libraries/chia-relic/default.nix
new file mode 100644
index 000000000000..fe4893bd939d
--- /dev/null
+++ b/pkgs/development/libraries/chia-relic/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, cmake, gmp
+, substituteAll
+}:
+
+stdenv.mkDerivation {
+  pname = "relic";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = "relic";
+    rev = "215c69966cb78b255995f0ee9c86bbbb41c3c42b";
+    sha256 = "sha256-wivK18Cp7BMZJvrYxJgSHInRZgFgsgSzd0YIy5IWoYA=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake gmp ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Chia-Network/relic";
+    description = "RELIC is a modern research-oriented cryptographic meta-toolkit with emphasis on efficiency and flexibility. RELIC can be used to build efficient and usable cryptographic toolkits tailored for specific security levels and algorithmic choices.";
+    license = [licenses.asl20 licenses.lgpl21Only];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abueide ];
+  };
+}
diff --git a/pkgs/development/libraries/chia-relic/dont_fetch_dependencies.patch b/pkgs/development/libraries/chia-relic/dont_fetch_dependencies.patch
new file mode 100644
index 000000000000..76008a523c56
--- /dev/null
+++ b/pkgs/development/libraries/chia-relic/dont_fetch_dependencies.patch
@@ -0,0 +1,36 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7922652..a1519ae 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -31,29 +31,18 @@ set(CMAKE_MODULE_PATH
+ include(FetchContent)
+ 
+ FetchContent_Declare(Sodium
+-  GIT_REPOSITORY https://github.com/AmineKhaldi/libsodium-cmake.git
+-  # Latest commit at the moment this was added here
+-  # Anchored to libsodium v1.0.18
+-  GIT_TAG f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65
++  URL @sodium_src@
+ )
+ set(SODIUM_PCH "on" CACHE STRING "")
+ set(SODIUM_DISABLE_TESTS "on" CACHE STRING "")
+ set(SODIUM_CHIA_MINIMAL "on" CACHE STRING "")
+ FetchContent_MakeAvailable(Sodium)
+ 
+-if (DEFINED ENV{RELIC_MAIN})
+-  set(RELIC_GIT_TAG "origin/main")
+-else ()
+-  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
+-  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
+-endif ()
+-
+ message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
+ 
+ FetchContent_Declare(
+   relic
+-  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
+-  GIT_TAG ${RELIC_GIT_TAG}
++  SOURCE_DIR @relic_src@
+ )
+ 
+ # Relic related options
diff --git a/pkgs/development/libraries/libsodium-cmake/default.nix b/pkgs/development/libraries/libsodium-cmake/default.nix
new file mode 100644
index 000000000000..dacf17f003d8
--- /dev/null
+++ b/pkgs/development/libraries/libsodium-cmake/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, cmake
+, substituteAll
+}:
+
+stdenv.mkDerivation {
+  pname = "libsodium-cmake";
+  version = "revf73a3fe";
+
+  src = fetchFromGitHub {
+    owner = "AmineKhaldi";
+    repo = "libsodium-cmake";
+    rev = "f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65";
+    sha256 = "sha256-lGz7o6DQVAuEc7yTp8bYS2kwjzHwGaNjugDi1ruRJOA=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [
+    "-DSODIUM_MINIMAL=true"
+    "-DSODIUM_DISABLE_TESTS=true"
+  ];
+
+  installPhase = ''
+    ls
+    echo $out
+    ls $out
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    homepage = "https://github.com/AmineKhaldi/libsodium-cmake";
+    description = "Wrapper around the libsodium repository providing good integration with CMake when using FetchContent or adding it as a submodule.";
+    license = licenses.isc;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abueide ];
+  };
+}
diff --git a/pkgs/development/libraries/libsodium-cmake/dont_configure.patch b/pkgs/development/libraries/libsodium-cmake/dont_configure.patch
new file mode 100644
index 000000000000..6d16b809c080
--- /dev/null
+++ b/pkgs/development/libraries/libsodium-cmake/dont_configure.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2132da2..9ce5870 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -333,10 +333,6 @@ if(SODIUM_MINIMAL OR SODIUM_CHIA_MINIMAL)
+     set(SODIUM_LIBRARY_MINIMAL_DEF "#define SODIUM_LIBRARY_MINIMAL 1")
+ endif()
+ 
+-configure_file(
+-    libsodium/src/libsodium/include/sodium/version.h.in
+-    ${CMAKE_CURRENT_SOURCE_DIR}/libsodium/src/libsodium/include/sodium/version.h
+-)
+ 
+ if(NOT SODIUM_DISABLE_TESTS)
+     enable_testing()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a154cab5fa..a56d2b1c8e47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17381,7 +17381,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  chipmunk = callPackage ../development/libraries/chipmunk {};
+
+  chia-relic = callPackage ../development/libraries/chia-relic { };
+
+  chipmunk = callPackage ../development/libraries/chipmunk { };
 
   chmlib = callPackage ../development/libraries/chmlib { };
 
@@ -19750,6 +19753,8 @@ with pkgs;
 
   libsodium = callPackage ../development/libraries/libsodium { };
 
+  libsodium-cmake = callPackage ../development/libraries/libsodium-cmake { };
+
   libsoup = callPackage ../development/libraries/libsoup { };
 
   libsoup_3 = callPackage ../development/libraries/libsoup/3.x.nix { };
