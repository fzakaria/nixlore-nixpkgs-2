From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] circt: refactor patch to substituteInPlace
Date: Tue, 01 Aug 2023 05:42:52 +0000
Message-ID: <246499.patch.2838d990639d@nixpkgs.nixlore.dev>
In-Reply-To: <246499@nixpkgs.nixlore.dev>
References: <246499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246499/commits/2838d990639de962915b9701b1b0e3bc85938265
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/circt/circt-version.diff        | 34 -------------------
 pkgs/development/compilers/circt/default.nix  | 11 ++----
 2 files changed, 3 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/development/compilers/circt/circt-version.diff

diff --git a/pkgs/development/compilers/circt/circt-version.diff b/pkgs/development/compilers/circt/circt-version.diff
deleted file mode 100644
index 94ece9ec45f7..000000000000
--- a/pkgs/development/compilers/circt/circt-version.diff
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/cmake/modules/GenVersionFile.cmake b/cmake/modules/GenVersionFile.cmake
-index 570088f39..700399173 100644
---- a/cmake/modules/GenVersionFile.cmake
-+++ b/cmake/modules/GenVersionFile.cmake
-@@ -6,27 +6,8 @@
- #   DRY_RUN             - If true, make the version unknown.
- #   SOURCE_ROOT         - Path to root directory of source
- 
--set(GIT_DESCRIBE_DEFAULT "unknown git version")
--if (DRY_RUN)
--  set(GIT_DESCRIBE_OUTPUT "${GIT_DESCRIBE_DEFAULT}")
--else ()
--  message(STATUS "Generating ${OUT_FILE} from ${IN_FILE} by `git describe --dirty --tags --match ${RELEASE_PATTERN}`")
--  find_package(Git QUIET)
--  if (Git_FOUND)
--    execute_process(COMMAND ${GIT_EXECUTABLE} describe --dirty --tags --match ${RELEASE_PATTERN}
--      WORKING_DIRECTORY "${SOURCE_ROOT}"
--      RESULT_VARIABLE GIT_OUTPUT_RESULT
--      OUTPUT_VARIABLE GIT_DESCRIBE_OUTPUT
--      OUTPUT_STRIP_TRAILING_WHITESPACE)
--    if (NOT ${GIT_OUTPUT_RESULT} EQUAL 0)
--      message(WARNING "git describe failed, set version to ${GIT_DESCRIBE_DEFAULT}")
--      set(GIT_DESCRIBE_OUTPUT "${GIT_DESCRIBE_DEFAULT}")
--    endif ()
--  else ()
--    message(WARNING "Git not found: ${GIT_EXECUTABLE}, set version to ${GIT_DESCRIBE_DEFAULT}")
--    set(GIT_DESCRIBE_OUTPUT "${GIT_DESCRIBE_DEFAULT}")
--  endif ()
--endif()
-+message(WARNING "Git can't be used in the nix build system, set version to ${GIT_DESCRIBE_OUTPUT}")
-+set(GIT_DESCRIBE_OUTPUT "@version@")
- 
- # This command will prepend CMAKE_CURRENT_{SOURCE,BINARY}_DIR if <input> or <output> is relative,
- # that's why I need IN_FILE and OUT_FILE to be absolute path.
\ No newline at end of file
diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index 17f49810ed24..8e2a009a1db2 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -6,7 +6,6 @@
 , git
 , fetchFromGitHub
 , ninja
-, substituteAll
 }:
 
 let
@@ -23,13 +22,6 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  patches = [
-    # circt uses git to check its version,
-    # but when cloned on nix it can't access git.
-    # So this patch hard codes the version.
-    (substituteAll { src = ./circt-version.diff; version = src.rev; })
-  ];
-
   requiredSystemFeatures = [ "big-parallel" ];
 
   nativeBuildInputs = [ cmake ninja git pythonEnv ];
@@ -62,6 +54,9 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     find ./test -name '*.mlir' -exec sed -i 's|/usr/bin/env|${coreutils}/bin/env|g' {} \;
+    # circt uses git to check its version, but when cloned on nix it can't access git.
+    # So this hard codes the version.
+    substituteInPlace cmake/modules/GenVersionFile.cmake --replace "unknown git version" "${src.rev}"
   '';
 
   installPhase = ''
