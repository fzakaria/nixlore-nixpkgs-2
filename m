From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bladebit: init at 2.0.1
Date: Wed, 16 Nov 2022 19:48:40 +0000
Message-ID: <201542.patch.0020a9f34dc8@nixpkgs.nixlore.dev>
In-Reply-To: <201542@nixpkgs.nixlore.dev>
References: <201542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201542/commits/0020a9f34dc83f44d93b5f10a359f740e7ac4aee
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Andrea Bueide <andrea@abueide.com>
---
 .../blockchains/bladebit/default.nix          | 49 +++++++++++++++++++
 .../bladebit/dont_fetch_dependencies.patch    | 41 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bladebit/default.nix
 create mode 100644 pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
new file mode 100644
index 000000000000..52c61d5a510e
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
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-d82oAnAfLYogAR7Mertg88IrdO+kME9f/bh8ebIn6Rs=";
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
index 000000000000..6953d4a26909
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch
@@ -0,0 +1,41 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 66cc8a4..99ac667 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -41,8 +41,7 @@ include(FetchContent)
+ 
+ FetchContent_Declare(
+   bls
+-  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
+-  GIT_TAG        1.0.10
++  SOURCE_DIR @blspy_src@
+ )
+ 
+ set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
+@@ -59,12 +58,6 @@ if(${CMAKE_SYSTEM_NAME} MATCHES "Linux")
+     set(platform_libs ${NUMA_LIBRARY})
+ endif()
+ 
+-# Catch
+-# TODO: Add configuration var to disable this
+-include(cmake_modules/FindCatch2.cmake)
+-set_target_properties(Catch2 PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+-set_target_properties(Catch2WithMain PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+-
+ 
+ # Config
+ set(c_opts)
+@@ -414,13 +407,6 @@ target_link_libraries(fsegen PRIVATE lib_bladebit)
+ # )
+ # target_link_libraries(plot_tool PRIVATE lib_bladebit)
+ 
+-# Tests
+-add_executable(tests ${src_tests} ${bb_headers})
+-target_compile_options(tests PUBLIC $<$<CONFIG:Release>:${c_opts} ${release_c_opts} ${tests_c_opts}>)
+-target_compile_options(tests PUBLIC $<$<CONFIG:Debug>:${c_opts} ${debug_c_opts} ${tests_c_opts}>)
+-set_target_properties(tests PROPERTIES MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
+-target_link_libraries(tests PRIVATE lib_bladebit Catch2::Catch2WithMain)
+-
+ # Pretty source view for IDE projects
+ source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR}/src 
+     FILES ${src_full} ${bb_headers}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 753c5d237ff0..48e9240222b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33497,6 +33497,8 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
+  bladebit = callPackage ../applications/blockchains/bladebit { };
+
   btcd = callPackage ../applications/blockchains/btcd { };
 
   cgminer = callPackage ../applications/blockchains/cgminer { };
