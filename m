From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaformatter: combine with duplicate package lua-format, remove submodule usage
Date: Wed, 18 Aug 2021 21:22:30 +0000
Message-ID: <134716.patch.6dd3bfff7af4@nixpkgs.nixlore.dev>
In-Reply-To: <134716@nixpkgs.nixlore.dev>
References: <134716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134716/commits/6dd3bfff7af4ab458a262d0950eb012b9acfd31a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/luaformatter/default.nix            | 30 +++++----
 .../tools/luaformatter/fix-lib-paths.patch    | 67 +++++++++++++++++++
 pkgs/tools/misc/lua-format/default.nix        | 32 ---------
 .../tools/misc/lua-format/fix-lib-paths.patch | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 83 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/development/tools/luaformatter/fix-lib-paths.patch
 delete mode 100644 pkgs/tools/misc/lua-format/default.nix
 delete mode 100644 pkgs/tools/misc/lua-format/fix-lib-paths.patch

diff --git a/pkgs/development/tools/luaformatter/default.nix b/pkgs/development/tools/luaformatter/default.nix
index 2745e7e01b13..5fb82b0fb4c9 100644
--- a/pkgs/development/tools/luaformatter/default.nix
+++ b/pkgs/development/tools/luaformatter/default.nix
@@ -1,31 +1,33 @@
-{ cmake, fetchFromGitHub, lib, stdenv }:
+{ lib, stdenv, fetchFromGitHub, substituteAll, antlr4, libargs, catch2, cmake, libyamlcpp }:
 
 stdenv.mkDerivation rec {
   pname = "luaformatter";
   version = "1.3.6";
 
   src = fetchFromGitHub {
-    owner = "koihik";
-    repo = "luaformatter";
+    owner = "Koihik";
+    repo = "LuaFormatter";
     rev = version;
-    sha256 = "0440kdab5i0vhlk71sbprdrhg362al8jqpy7w2vdhcz1fpi5cm0b";
-    fetchSubmodules = true;
+    sha256 = "14l1f9hrp6m7z3cm5yl0njba6gfixzdirxjl8nihp9val0685vm0";
   };
 
+  patches = [
+    (substituteAll {
+      src = ./fix-lib-paths.patch;
+      antlr4RuntimeCpp = antlr4.runtime.cpp.dev;
+      inherit libargs catch2 libyamlcpp;
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp lua-format $out/bin
-    runHook postInstall
-  '';
+  buildInputs = [ antlr4.runtime.cpp libyamlcpp ];
 
   meta = with lib; {
-    description = "Code formatter for lua";
-    homepage = "https://github.com/koihik/luaformatter";
+    description = "Code formatter for Lua";
+    homepage = "https://github.com/Koihik/LuaFormatter";
     license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda SuperSandro2000 ];
     mainProgram = "lua-format";
   };
 }
diff --git a/pkgs/development/tools/luaformatter/fix-lib-paths.patch b/pkgs/development/tools/luaformatter/fix-lib-paths.patch
new file mode 100644
index 000000000000..fce2347d8e0e
--- /dev/null
+++ b/pkgs/development/tools/luaformatter/fix-lib-paths.patch
@@ -0,0 +1,67 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4a21b94..0ac7911 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -67,10 +67,10 @@ endif()
+ 
+ include_directories(
+   ${PROJECT_SOURCE_DIR}/generated/
+-  ${PROJECT_SOURCE_DIR}/third_party/
+-  ${PROJECT_SOURCE_DIR}/third_party/Catch2/single_include
+-  ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/include
+-  ${PROJECT_SOURCE_DIR}/third_party/antlr4/runtime/Cpp/runtime/src
++  @libargs@/include
++  @catch2@/include
++  @libyamlcpp@/include
++  @antlr4RuntimeCpp@/include/antlr4-runtime
+   ${PROJECT_SOURCE_DIR}/src/
+   )
+ 
+@@ -92,9 +92,6 @@ file(GLOB_RECURSE yaml-cpp-src
+   ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/src/*.cpp
+   )
+ 
+-add_library (antlr4-cpp-runtime ${antlr4-cpp-src})
+-add_library (yaml-cpp ${yaml-cpp-src})
+-
+ add_executable(lua-format ${src_dir} src/main.cpp)
+ 
+ if(WIN32)
+@@ -104,7 +101,7 @@ endif()
+ 
+ set_target_properties(lua-format PROPERTIES LINKER_LANGUAGE CXX)
+ 
+-target_link_libraries(lua-format yaml-cpp antlr4-cpp-runtime ${extra-libs})
++target_link_libraries(lua-format yaml-cpp antlr4-runtime ${extra-libs})
+ 
+ install(TARGETS lua-format
+   RUNTIME DESTINATION bin
+@@ -135,7 +132,7 @@ if(BUILD_TESTS)
+   endif()
+ 
+   target_compile_definitions(lua-format-test PUBLIC PROJECT_PATH="${PROJECT_SOURCE_DIR}")
+-  target_link_libraries(lua-format-test yaml-cpp antlr4-cpp-runtime ${extra-libs})
++  target_link_libraries(lua-format-test yaml-cpp antlr4-runtime ${extra-libs})
+ 
+   add_test(NAME args COMMAND lua-format-test [args])
+   add_test(NAME config COMMAND lua-format-test [config])
+diff --git a/src/main.cpp b/src/main.cpp
+index 38962a2..332aad6 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -1,4 +1,4 @@
+-#include <args/args.hxx>
++#include <args.hxx>
+ #include <cstdlib>
+ #include <fstream>
+ #include <iostream>
+diff --git a/test/test_args.cpp b/test/test_args.cpp
+index 69a5746..b988d00 100644
+--- a/test/test_args.cpp
++++ b/test/test_args.cpp
+@@ -1,4 +1,4 @@
+-#include <args/args.hxx>
++#include <args.hxx>
+ #include <catch2/catch.hpp>
+ #include <iostream>
+ #include <tuple>
diff --git a/pkgs/tools/misc/lua-format/default.nix b/pkgs/tools/misc/lua-format/default.nix
deleted file mode 100644
index 9aad25ce7299..000000000000
--- a/pkgs/tools/misc/lua-format/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, antlr4, libargs, catch2, cmake, libyamlcpp }:
-
-stdenv.mkDerivation rec {
-  pname = "lua-format";
-  version = "1.3.6";
-
-  src = fetchFromGitHub {
-    owner = "Koihik";
-    repo = "LuaFormatter";
-    rev = version;
-    sha256 = "14l1f9hrp6m7z3cm5yl0njba6gfixzdirxjl8nihp9val0685vm0";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-lib-paths.patch;
-      antlr4RuntimeCpp = antlr4.runtime.cpp.dev;
-      inherit libargs catch2 libyamlcpp;
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ antlr4.runtime.cpp libyamlcpp ];
-
-  meta = with lib; {
-    description = "Code formatter for Lua";
-    homepage = "https://github.com/Koihik/LuaFormatter";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/tools/misc/lua-format/fix-lib-paths.patch b/pkgs/tools/misc/lua-format/fix-lib-paths.patch
deleted file mode 100644
index fce2347d8e0e..000000000000
--- a/pkgs/tools/misc/lua-format/fix-lib-paths.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 4a21b94..0ac7911 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -67,10 +67,10 @@ endif()
- 
- include_directories(
-   ${PROJECT_SOURCE_DIR}/generated/
--  ${PROJECT_SOURCE_DIR}/third_party/
--  ${PROJECT_SOURCE_DIR}/third_party/Catch2/single_include
--  ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/include
--  ${PROJECT_SOURCE_DIR}/third_party/antlr4/runtime/Cpp/runtime/src
-+  @libargs@/include
-+  @catch2@/include
-+  @libyamlcpp@/include
-+  @antlr4RuntimeCpp@/include/antlr4-runtime
-   ${PROJECT_SOURCE_DIR}/src/
-   )
- 
-@@ -92,9 +92,6 @@ file(GLOB_RECURSE yaml-cpp-src
-   ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/src/*.cpp
-   )
- 
--add_library (antlr4-cpp-runtime ${antlr4-cpp-src})
--add_library (yaml-cpp ${yaml-cpp-src})
--
- add_executable(lua-format ${src_dir} src/main.cpp)
- 
- if(WIN32)
-@@ -104,7 +101,7 @@ endif()
- 
- set_target_properties(lua-format PROPERTIES LINKER_LANGUAGE CXX)
- 
--target_link_libraries(lua-format yaml-cpp antlr4-cpp-runtime ${extra-libs})
-+target_link_libraries(lua-format yaml-cpp antlr4-runtime ${extra-libs})
- 
- install(TARGETS lua-format
-   RUNTIME DESTINATION bin
-@@ -135,7 +132,7 @@ if(BUILD_TESTS)
-   endif()
- 
-   target_compile_definitions(lua-format-test PUBLIC PROJECT_PATH="${PROJECT_SOURCE_DIR}")
--  target_link_libraries(lua-format-test yaml-cpp antlr4-cpp-runtime ${extra-libs})
-+  target_link_libraries(lua-format-test yaml-cpp antlr4-runtime ${extra-libs})
- 
-   add_test(NAME args COMMAND lua-format-test [args])
-   add_test(NAME config COMMAND lua-format-test [config])
-diff --git a/src/main.cpp b/src/main.cpp
-index 38962a2..332aad6 100644
---- a/src/main.cpp
-+++ b/src/main.cpp
-@@ -1,4 +1,4 @@
--#include <args/args.hxx>
-+#include <args.hxx>
- #include <cstdlib>
- #include <fstream>
- #include <iostream>
-diff --git a/test/test_args.cpp b/test/test_args.cpp
-index 69a5746..b988d00 100644
---- a/test/test_args.cpp
-+++ b/test/test_args.cpp
-@@ -1,4 +1,4 @@
--#include <args/args.hxx>
-+#include <args.hxx>
- #include <catch2/catch.hpp>
- #include <iostream>
- #include <tuple>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02eecacd68ce..cf341e1bf551 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -971,8 +971,6 @@ with pkgs;
 
   logseq = callPackage ../applications/misc/logseq { };
 
-  lua-format = callPackage ../tools/misc/lua-format { };
-
   lxterminal = callPackage ../applications/terminal-emulators/lxterminal { };
 
   microcom = callPackage ../applications/terminal-emulators/microcom { };
