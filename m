From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bladebit: init at 3.0.0
Date: Sat, 02 Sep 2023 09:26:03 +0000
Message-ID: <252913.patch.87962046ccee@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913/commits/87962046ccee17adc836d8989368bc76edf110f9
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bladebit/default.nix          |  49 ++++++++
 .../bladebit/dont_fetch_dependencies.patch    |  14 +++
 .../blockchains/bladebit/find_bls.patch       | 115 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 180 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bladebit/default.nix
 create mode 100644 pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch
 create mode 100644 pkgs/applications/blockchains/bladebit/find_bls.patch

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
new file mode 100644
index 0000000000000..fa7b62c5bb88a
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, applyPatches
+, cmake
+, numactl
+, substituteAll
+, python3Packages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bladebit";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-CEpyaWI0FhDUnMJG0IFpWWrjVRlNKEOLPzUBBjQLkTw=";
+  };
+
+  patches = [
+    # prevent CMake from trying to get libraries on the Internet
+    (substituteAll {
+      src = ./dont_fetch_dependencies.patch;
+      blspy_src = applyPatches { inherit (python3Packages.blspy) src patches; };
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ numactl ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 bladebit $out/bin/bladebit
+
+    runHook postInstall
+  '';
+
+
+  meta = with lib; {
+    homepage = "https://github.com/Chia-Network/bladebit";
+    description = "BladeBit - Fast Chia (XCH) k32-only Plotter";
+    license = with licenses; [ asl20 ];
+    maintainers = teams.chia.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch b/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch
new file mode 100644
index 0000000000000..8db14f6084566
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 56595d7..4856d6f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -100,8 +100,7 @@ if(NOT ${BB_HARVESTER_ONLY})
+     # BLS
+     FetchContent_Declare(
+     bls
+-    GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
+-    GIT_TAG        2.0.2
++    SOURCE_DIR @blspy_src@
+     EXCLUDE_FROM_ALL ${BB_IS_DEPENDENCY}
+     )
+ 
diff --git a/pkgs/applications/blockchains/bladebit/find_bls.patch b/pkgs/applications/blockchains/bladebit/find_bls.patch
new file mode 100644
index 0000000000000..6bcc8bd134319
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/find_bls.patch
@@ -0,0 +1,115 @@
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
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a802237..3adb4fb 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -14,6 +14,7 @@ endif()
+ 
+ set(CMAKE_OSX_DEPLOYMENT_TARGET "10.14" CACHE STRING "macOS minimum supported version.")
+ set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>" CACHE STRING "MSVC Runtime Library")
++set(BUILD_BLADEBIT_TESTS "1" CACHE STRING "")
+ 
+ project(bladebit C CXX ASM)
+ 
+@@ -36,23 +37,11 @@ set(CMAKE_MODULE_PATH
+ #
+ set(platform_libs)
+ 
+-# BLS
+-include(FetchContent)
+-
+-FetchContent_Declare(
+-  bls
+-  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
+-  GIT_TAG        1.0.10
+-)
+-
+-set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
+-set(BUILD_BLS_TESTS "0" CACHE STRING "")
+-set(BUILD_BLS_BENCHMARKS "0" CACHE STRING "")
+-FetchContent_MakeAvailable(bls)
+-
+ # Threads
+ find_package(Threads REQUIRED)
+ 
++
++
+ # NUMA
+ if(${CMAKE_SYSTEM_NAME} MATCHES "Linux")
+     find_package(NUMA REQUIRED)
+@@ -61,9 +50,11 @@ endif()
+ 
+ # Catch
+ # TODO: Add configuration var to disable this
+-include(cmake_modules/FindCatch2.cmake)
+-set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+-set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
++if(BUILD_BLADEBIT_TESTS)
++    include(cmake_modules/FindCatch2.cmake)
++    set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
++    set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
++endif()
+ 
+ 
+ # Config
+@@ -196,15 +187,15 @@ if("${CMAKE_CXX_COMPILER_ID}" STREQUAL "MSVC")
+ 
+     # Dependency config
+     target_compile_options(bls     PRIVATE /MP)
+-    target_compile_options(relic_s PRIVATE /MP)
++    target_compile_options(relic_s   PRIVATE /MP)
+     target_compile_options(sodium  PRIVATE /MP)
+ 
+     target_compile_options(bls     PRIVATE $<$<CONFIG:Release>:/MT>)
+-    target_compile_options(relic_s PRIVATE $<$<CONFIG:Release>:/MT>)
++    target_compile_options(relic_s   PRIVATE $<$<CONFIG:Release>:/MT>)
+     target_compile_options(sodium  PRIVATE $<$<CONFIG:Release>:/MT>)
+ 
+     target_compile_options(bls     PRIVATE $<$<CONFIG:Debug>:/MTd>)
+-    target_compile_options(relic_s PRIVATE $<$<CONFIG:Debug>:/MTd>)
++    target_compile_options(relic_s   PRIVATE $<$<CONFIG:Debug>:/MTd>)
+     target_compile_options(sodium  PRIVATE $<$<CONFIG:Debug>:/MTd>)
+     
+ else()
+@@ -380,6 +371,7 @@ set(bb_include_dirs
+ #     target_include_directories(${tgt} PRIVATE ${bb_include_dirs})
+ # endmacro()
+ 
++
+ # BladeBit
+ add_library(lib_bladebit ${bb_sources} ${bb_headers} src/plotdisk/k32/FpMatchBounded.inl src/plotdisk/k32/F1Bounded.inl)
+ 
+@@ -387,8 +379,8 @@ set_target_properties(lib_bladebit PROPERTIES
+         OUTPUT_NAME bladebit
+         MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>"
+ )
+-target_link_libraries(lib_bladebit PUBLIC Threads::Threads bls ${platform_libs})
+-target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs})
++target_link_libraries(lib_bladebit PUBLIC Threads::Threads @gmp@/lib/libgmp.so  @bls@/lib/libbls.a @relic@/lib/librelic_s.a @sodium@/lib/libsodium.so ${platform_libs})
++target_include_directories(lib_bladebit PUBLIC ${bb_include_dirs} @gmpdev@/include/ @relic@/include/relic @bls@/include/chiabls)
+ 
+ target_compile_options(lib_bladebit PUBLIC $<$<CONFIG:Release>:${c_opts} ${release_c_opts}>)
+ target_compile_options(lib_bladebit PUBLIC $<$<CONFIG:Debug>:${c_opts} ${debug_c_opts}>)
+@@ -415,11 +407,13 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a7ff9b291293..02345cf899a99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37015,6 +37015,8 @@ with pkgs;
 
   cgminer = callPackage ../applications/blockchains/cgminer { };
 
+  bladebit = callPackage ../applications/blockchains/bladebit { };
+
   chia = callPackage ../applications/blockchains/chia { };
 
   chia-dev-tools = callPackage ../applications/blockchains/chia-dev-tools { };
