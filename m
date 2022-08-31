From: "Robin Mattheussen" <me@romatthe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ja2-stracciatella: 0.17.0 -> 0.19.1
Date: Wed, 31 Aug 2022 06:48:38 +0000
Message-ID: <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
In-Reply-To: <189074@nixpkgs.nixlore.dev>
References: <189074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189074/commits/05c16704ee7673341cc8d81b7a0a0ca6ac54887d
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  10 ++
 pkgs/games/ja2-stracciatella/default.nix      |  73 ++++++++---
 .../patches/extra-data-dir-rust.patch         |  46 +++++++
 .../patches/remove-rust-buildstep.patch       | 115 ++++++++++++++++++
 .../remove-rust-buildstep.patch               |  73 -----------
 pkgs/top-level/all-packages.nix               |   4 +-
 6 files changed, 227 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/games/ja2-stracciatella/patches/extra-data-dir-rust.patch
 create mode 100644 pkgs/games/ja2-stracciatella/patches/remove-rust-buildstep.patch
 delete mode 100644 pkgs/games/ja2-stracciatella/remove-rust-buildstep.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08f9d57a5407..e21467f1b479 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11290,6 +11290,16 @@
     githubId = 710906;
     name = "Roel van Dijk";
   };
+  romatthe = {
+    email = "me@romatthe.dev";
+    matrix = "@romatthe:matrix.org";
+    github = "romatthe";
+    githubId = 8373222;
+    name = "Robin Mattheussen";
+    keys = [{
+      fingerprint = "F091 CD76 1D44 A8B5 5AF4  26F2 8DC3 890E 89ED E9DF";
+    }];
+  };
   romildo = {
     email = "malaquias@gmail.com";
     github = "romildo";
diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
index ea363c969429..95cd2d110cf7 100644
--- a/pkgs/games/ja2-stracciatella/default.nix
+++ b/pkgs/games/ja2-stracciatella/default.nix
@@ -1,38 +1,71 @@
-{ stdenv, lib, fetchurl, fetchFromGitHub, cmake, python3, rustPlatform, SDL2, fltk, rapidjson, gtest, Carbon, Cocoa }:
+{ stdenv
+, lib
+, fetchurl
+, fetchFromGitHub
+, makeWrapper
+, cmake
+, python3
+, rustPlatform
+, SDL2
+, fltk
+, lua5_3
+, rapidjson
+, gtest }:
 let
-  version = "0.17.0";
+  version = "0.19.1";
+  urls = {
+    miniaudio = "https://github.com/mackron/miniaudio/archive/634cdb028f340075ae8e8a1126620695688d2ac3.zip";
+    sol2 = "https://github.com/ThePhD/sol2/archive/v3.2.2.zip";
+    stringTheory = "https://github.com/zrax/string_theory/archive/3.1.tar.gz";
+  };
   src = fetchFromGitHub {
     owner = "ja2-stracciatella";
     repo = "ja2-stracciatella";
     rev = "v${version}";
-    sha256 = "0m6rvgkba29jy3yq5hs1sn26mwrjl6mamqnv4plrid5fqaivhn6j";
+    sha256 = "sha256-yZgJQyCEPMGp8n0eE8PEnLcDHKFebJi9hflot1FxmhQ=";
   };
   libstracciatella = rustPlatform.buildRustPackage {
     pname = "libstracciatella";
     inherit version;
     src = "${src}/rust";
-    cargoHash = "sha256-asUt+wUpwwDvSyuNZds6yMC4Ef4D8woMYWamzcJJiy4=";
+    cargoHash = "sha256-N59ezcshofFjK3sR2ojNPAffq8x7aAWQZZHT6fx/sm4=";
+
+    # Required to have the Rust library read the correct environment from the wrapper
+    patches = [ ./patches/extra-data-dir-rust.patch ];
 
     preBuild = ''
       mkdir -p $out/include/stracciatella
       export HEADER_LOCATION=$out/include/stracciatella/stracciatella.h
     '';
   };
-  stringTheoryUrl = "https://github.com/zrax/string_theory/archive/3.1.tar.gz";
+  miniaudio = fetchurl {
+    url = urls.miniaudio;
+    sha256 = "1v1jwYFGB3QUx2GipWAblql98Tsrad/sgD35t7F8zok=";
+  };
   stringTheory = fetchurl {
-    url = stringTheoryUrl;
+    url = urls.stringTheory;
     sha256 = "1flq26kkvx2m1yd38ldcq2k046yqw07jahms8a6614m924bmbv41";
   };
+  sol2 = fetchurl {
+    url = urls.sol2;
+    sha256 = "oGC/QRUSSf/oLJepJf9ksNNGUCyTOPByduXNn6Rr06Q=";
+  };
 in
 stdenv.mkDerivation {
   pname = "ja2-stracciatella";
   inherit src version;
 
-  nativeBuildInputs = [ cmake python3 ];
-  buildInputs = [ SDL2 fltk rapidjson gtest ] ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa ];
+  nativeBuildInputs = [ cmake python3 makeWrapper ];
+  buildInputs = [ SDL2 fltk lua5_3 rapidjson gtest ];
+
+  patches = [ ./patches/remove-rust-buildstep.patch ];
 
-  patches = [
-    ./remove-rust-buildstep.patch
+  cmakeFlags = [
+    "-DLOCAL_LUA_LIB=OFF"
+    "-DLOCAL_RAPIDJSON_LIB=OFF"
+    "-DLOCAL_GTEST_LIB=OFF"
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+    "-DEXTRA_DATA_DIR=$out/share/ja2"
   ];
 
   preConfigure = ''
@@ -43,20 +76,24 @@ stdenv.mkDerivation {
       --replace bin/ja2-resource-pack ${libstracciatella}/bin/ja2-resource-pack
 
     # Patch dependencies that are usually loaded by url
+    substituteInPlace dependencies/lib-miniaudio/getter/CMakeLists.txt.in \
+      --replace ${urls.miniaudio} file://${miniaudio}
     substituteInPlace dependencies/lib-string_theory/builder/CMakeLists.txt.in \
-      --replace ${stringTheoryUrl} file://${stringTheory}
-
-    cmakeFlagsArray+=("-DLOCAL_RAPIDJSON_LIB=OFF" "-DLOCAL_GTEST_LIB=OFF" "-DEXTRA_DATA_DIR=$out/share/ja2")
+      --replace ${urls.stringTheory} file://${stringTheory}
+    substituteInPlace dependencies/lib-sol2/getter/CMakeLists.txt.in \
+      --replace ${urls.sol2} file://${sol2}
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    HOME=/tmp $out/bin/ja2 -unittests
+  postInstall = ''
+    wrapProgram $out/bin/ja2 --set EXTRA_DATA_DIR $out/share/ja2
+    wrapProgram $out/bin/ja2-launcher --set EXTRA_DATA_DIR $out/share/ja2
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Jagged Alliance 2, with community fixes";
-    license = "SFI Source Code license agreement";
     homepage = "https://ja2-stracciatella.github.io/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ romatthe ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/games/ja2-stracciatella/patches/extra-data-dir-rust.patch b/pkgs/games/ja2-stracciatella/patches/extra-data-dir-rust.patch
new file mode 100644
index 000000000000..97d65afff198
--- /dev/null
+++ b/pkgs/games/ja2-stracciatella/patches/extra-data-dir-rust.patch
@@ -0,0 +1,46 @@
+diff --git a/stracciatella/src/stracciatella.rs b/stracciatella/src/stracciatella.rs
+index d8586181d..79a5acdb6 100644
+--- a/stracciatella/src/stracciatella.rs
++++ b/stracciatella/src/stracciatella.rs
+@@ -20,35 +20,20 @@ pub mod unicode;
+ pub mod vfile;
+ pub mod vfs;
+
+-use std::io::ErrorKind;
++use std::env;
+ use std::path::PathBuf;
+
+-use log::warn;
+-
+ use crate::config::EngineOptions;
+ use crate::fs::canonicalize;
+
+ /// Returns the path to the assets directory.
+ /// It contains mods and externalized subdirectories.
+ pub fn get_assets_dir() -> PathBuf {
+-    let extra_data_dir_env = option_env!("EXTRA_DATA_DIR").unwrap_or(".");
+-    let extra_data_dir = std::env::current_exe()
+-        .and_then(|exe| {
+-            exe.parent()
+-                .map(|p| p.join(extra_data_dir_env))
+-                .ok_or_else(|| ErrorKind::NotFound.into())
+-        })
+-        .and_then(canonicalize);
++    let extra_data_dir_env = env::var("EXTRA_DATA_DIR");
++    let extra_data_dir = std::env::current_exe();
+
+-    match extra_data_dir {
+-        Ok(current_exe_dir) => current_exe_dir,
+-        Err(e) => {
+-            warn!(
+-                "Defaulting assets dir to {:?} because current exe dir could not determined. Reason: {:?}",
+-                extra_data_dir_env,
+-                e
+-            );
+-            extra_data_dir_env.into()
+-        }
++    match extra_data_dir_env {
++        Ok(env_dir) => env_dir.into(),
++        Err(e) => extra_data_dir.unwrap().into(),
+     }
+ }
diff --git a/pkgs/games/ja2-stracciatella/patches/remove-rust-buildstep.patch b/pkgs/games/ja2-stracciatella/patches/remove-rust-buildstep.patch
new file mode 100644
index 000000000000..043ebf03d7ab
--- /dev/null
+++ b/pkgs/games/ja2-stracciatella/patches/remove-rust-buildstep.patch
@@ -0,0 +1,115 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 00348fb3a..fb2bbcb96 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -85,6 +85,7 @@ set(LOCAL_SDL_LIB "" CACHE STRING "Use local SDL library from this directory")
+ # @see CARGO_BUILD_TARGET in dependencies/lib-stracciatella/CMakeLists.txt
+ option(BUILD_SDL_LIB "Build SDL from source" OFF)
+ option(LOCAL_FLTK_LIB "Build with fltk lib" OFF)
++option(LOCAL_LUA_LIB "Build with local lua lib" ON)
+ option(LOCAL_RAPIDJSON_LIB "Build with local rapidjson lib" ON)
+ option(LOCAL_GTEST_LIB "Build with local gtest lib" ON)
+ # @see LOCAL_STRING_THEORY_LIB in dependencies/lib-string_theory/CMakeLists.txt
+@@ -173,6 +174,12 @@ else()
+     set(RAPIDJSON_INCLUDE_DIRS "${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-rapidjson/rapidjson-1.1.0/include")
+ endif()
+
++if (NOT LOCAL_LUA_LIB)
++    find_package(Lua REQUIRED)
++else()
++    add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-lua")
++endif()
++
+ if(CMAKE_BUILD_TYPE STREQUAL "Debug")
+     add_definitions(-DENABLE_ASSERTS)
+ endif()
+@@ -192,15 +199,13 @@ if(BUILD_LAUNCHER)
+ endif()
+ message(STATUS "Fltk Libraries: ${FLTK_LIBRARIES}")
+
+-set(JA2_INCLUDES "")
++set(JA2_INCLUDES "include/stracciatella")
+ set(JA2_SOURCES "")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src/externalized")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src/game")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src/sgp")
+-add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-lua")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-sol2")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-smacker")
+-add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-stracciatella")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-string_theory")
+ add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-miniaudio")
+ if (MINGW)
+@@ -290,15 +295,28 @@ if(ANDROID)
+ else()
+     add_executable(${JA2_BINARY} ${JA2_SOURCES})
+ endif()
+-target_link_libraries(${JA2_BINARY} ${JA2_LIBRARIES})
++target_link_libraries(${JA2_BINARY} 
++    ${SDL2_LIBRARY} 
++    ${GTEST_LIBRARIES} 
++    dl 
++    lua
++    pthread 
++    smacker 
++    string_theory-internal
++    lib/libstracciatella_c_api.a 
++)
+
+-add_dependencies(${JA2_BINARY} stracciatella)
+ set_property(SOURCE ${CMAKE_SOURCE_DIR}/src/game/GameVersion.cc APPEND PROPERTY COMPILE_DEFINITIONS "GAME_VERSION=v${ja2-stracciatella_VERSION}")
+
+ if(BUILD_LAUNCHER)
+     add_executable(${LAUNCHER_BINARY} ${LAUNCHER_SOURCES})
+-    target_link_libraries(${LAUNCHER_BINARY} ${FLTK_LIBRARIES} ${STRACCIATELLA_LIBRARIES} ${LAUNCHER_LIBRARIES})
+-    add_dependencies(${LAUNCHER_BINARY} stracciatella)
++    target_link_libraries(${LAUNCHER_BINARY}
++        ${LAUNCHER_LIBRARIES}
++        ${FLTK_LIBRARIES} 
++        dl 
++        pthread 
++        lib/libstracciatella_c_api.a
++    )
+ endif()
+
+ macro(copy_assets_dir_to_ja2_binary_after_build DIR)
+@@ -391,7 +409,7 @@ set(CPACK_NSIS_DISPLAY_NAME "JA2 Stracciatella")
+ set(CPACK_NSIS_PACKAGE_NAME "JA2 Stracciatella")
+ set(CPACK_NSIS_URL_INFO_ABOUT "https://ja2-stracciatella.github.io/")
+
+-if(UNIX AND NOT MINGW AND NOT APPLE)
++if(UNIX)
+     if(CMAKE_SIZEOF_VOID_P EQUAL 8)
+         set(PACKAGE_ARCH "x86-64")
+     else()
+@@ -433,7 +451,7 @@ if (UNIX AND NOT MINGW AND NOT APPLE AND NOT ANDROID)
+         install(TARGETS ${LAUNCHER_BINARY} RUNTIME DESTINATION bin)
+     endif()
+     if(WITH_RUST_BINARIES)
+-        install(PROGRAMS "${STRACCIATELLA_EXECUTABLES}" DESTINATION bin)
++        install(PROGRAMS "bin/ja2-resource-pack" DESTINATION bin)
+     endif()
+     install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/assets/externalized assets/mods assets/unittests DESTINATION share/ja2)
+     if(WITH_EDITOR_SLF)
+@@ -457,7 +475,7 @@ else()
+         install(TARGETS ${LAUNCHER_BINARY} RUNTIME DESTINATION .)
+     endif()
+     if(WITH_RUST_BINARIES)
+-        install(PROGRAMS "${STRACCIATELLA_EXECUTABLES}" DESTINATION .)
++        install(PROGRAMS "bin/ja2-resource-pack" DESTINATION .)
+     endif()
+     install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/assets/externalized assets/mods assets/unittests DESTINATION .)
+     if(WITH_EDITOR_SLF)
+@@ -486,12 +504,6 @@ if (MINGW)
+     install(SCRIPT "${CMAKE_CURRENT_BINARY_DIR}/install-dlls-mingw.cmake")
+ endif()
+
+-if(APPLE)
+-    file(GLOB APPLE_DIST_FILES "${CMAKE_CURRENT_SOURCE_DIR}/assets/distr-files-mac/*.txt")
+-    install(FILES ${APPLE_DIST_FILES} DESTINATION .)
+-    install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-SDL2-2.0.20-macos/SDL2.framework DESTINATION .)
+-endif()
+-
+ ## Build AppImage
+
+ add_custom_target(package-appimage
diff --git a/pkgs/games/ja2-stracciatella/remove-rust-buildstep.patch b/pkgs/games/ja2-stracciatella/remove-rust-buildstep.patch
deleted file mode 100644
index 64e3c11b2502..000000000000
--- a/pkgs/games/ja2-stracciatella/remove-rust-buildstep.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e4e5547af..a3017d197 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -175,13 +175,12 @@ if(BUILD_LAUNCHER)
- endif()
- message(STATUS "Fltk Libraries: ${FLTK_LIBRARIES}")
- 
--set(JA2_INCLUDES "")
-+set(JA2_INCLUDES "include/stracciatella")
- set(JA2_SOURCES "")
- add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src/externalized")
- add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src/game")
- add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/src/sgp")
- add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-smacker")
--add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-stracciatella")
- add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-string_theory")
- 
- if(BUILD_LAUNCHER)
-@@ -239,14 +238,12 @@ string(LENGTH "${CMAKE_SOURCE_DIR}/src/" SOURCE_PATH_SIZE)
- add_definitions("-DSOURCE_PATH_SIZE=${SOURCE_PATH_SIZE}")
- 
- add_executable(${JA2_BINARY} ${JA2_SOURCES})
--target_link_libraries(${JA2_BINARY} ${SDL2_LIBRARY} ${GTEST_LIBRARIES} smacker ${STRACCIATELLA_LIBRARIES} string_theory-internal)
--add_dependencies(${JA2_BINARY} stracciatella)
-+target_link_libraries(${JA2_BINARY} ${SDL2_LIBRARY} ${GTEST_LIBRARIES} smacker lib/libstracciatella_c_api.a dl pthread string_theory-internal)
- set_property(SOURCE ${CMAKE_SOURCE_DIR}/src/game/GameVersion.cc APPEND PROPERTY COMPILE_DEFINITIONS "GAME_VERSION=v${ja2-stracciatella_VERSION}")
- 
- if(BUILD_LAUNCHER)
-     add_executable(${LAUNCHER_BINARY} ${LAUNCHER_SOURCES})
--    target_link_libraries(${LAUNCHER_BINARY} ${FLTK_LIBRARIES} ${STRACCIATELLA_LIBRARIES} string_theory-internal)
--    add_dependencies(${LAUNCHER_BINARY} stracciatella)
-+    target_link_libraries(${LAUNCHER_BINARY} ${FLTK_LIBRARIES} lib/libstracciatella_c_api.a dl pthread string_theory-internal)
- endif()
- 
- macro(copy_assets_dir_to_ja2_binary_after_build DIR)
-@@ -375,12 +372,12 @@ set(CPACK_PACKAGE_FILE_NAME "${PROJECT_NAME}_${CPACK_PACKAGE_VERSION}_${PACKAGE_
- 
- include(CPack)
- 
--if (UNIX AND NOT MINGW AND NOT APPLE)
-+if (UNIX)
-     install(TARGETS ${JA2_BINARY} RUNTIME DESTINATION bin)
-     if(BUILD_LAUNCHER)
-         install(TARGETS ${LAUNCHER_BINARY} RUNTIME DESTINATION bin)
-     endif()
--    install(PROGRAMS "${CMAKE_BINARY_DIR}/lib-stracciatella/bin/ja2-resource-pack${CMAKE_EXECUTABLE_SUFFIX}" DESTINATION bin)
-+    install(PROGRAMS "bin/ja2-resource-pack" DESTINATION bin)
-     install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/assets/externalized assets/mods assets/unittests DESTINATION share/ja2)
-     if(WITH_EDITOR_SLF)
-         install(FILES "${EDITORSLF_FILE}" DESTINATION share/ja2)
-@@ -400,7 +397,7 @@ else()
-     if(BUILD_LAUNCHER)
-         install(TARGETS ${LAUNCHER_BINARY} RUNTIME DESTINATION .)
-     endif()
--    install(PROGRAMS "${CMAKE_BINARY_DIR}/lib-stracciatella/bin/ja2-resource-pack${CMAKE_EXECUTABLE_SUFFIX}" DESTINATION .)
-+    install(PROGRAMS "bin/ja2-resource-pack" DESTINATION .)
-     install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/assets/externalized assets/mods assets/unittests DESTINATION .)
-     if(WITH_EDITOR_SLF)
-         install(FILES "${EDITORSLF_FILE}" DESTINATION .)
-@@ -428,12 +425,6 @@ if (MINGW)
-     install(SCRIPT "${CMAKE_CURRENT_BINARY_DIR}/install-dlls-mingw.cmake")
- endif()
- 
--if(APPLE)
--    file(GLOB APPLE_DIST_FILES "${CMAKE_CURRENT_SOURCE_DIR}/assets/distr-files-mac/*.txt")
--    install(FILES ${APPLE_DIST_FILES} DESTINATION .)
--    install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/dependencies/lib-SDL2-2.0.8-macos/SDL2.framework DESTINATION .)
--endif()
--
- ## Uninstall
- 
- add_custom_templated_target("uninstall")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 782942a62e40..d169083e9a59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33050,9 +33050,7 @@ with pkgs;
 
   ivan = callPackage ../games/ivan { };
 
-  ja2-stracciatella = callPackage ../games/ja2-stracciatella {
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-  };
+  ja2-stracciatella = callPackage ../games/ja2-stracciatella { };
 
   katago = callPackage ../games/katago { };
 
