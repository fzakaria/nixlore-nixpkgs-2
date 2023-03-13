From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osslsigncode: 2.3 -> 2.5
Date: Mon, 13 Mar 2023 17:59:09 +0000
Message-ID: <221030.patch.77f3fa8c58fd@nixpkgs.nixlore.dev>
In-Reply-To: <221030@nixpkgs.nixlore.dev>
References: <221030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221030/commits/77f3fa8c58fda2038c94322f28629c4f22c0b827
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/osslsigncode/darwin-cmake.patch     | 20 +++++++++++++++++++
 .../tools/osslsigncode/default.nix            | 10 ++++++----
 2 files changed, 26 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/tools/osslsigncode/darwin-cmake.patch

diff --git a/pkgs/development/tools/osslsigncode/darwin-cmake.patch b/pkgs/development/tools/osslsigncode/darwin-cmake.patch
new file mode 100644
index 000000000000..477a81c9c399
--- /dev/null
+++ b/pkgs/development/tools/osslsigncode/darwin-cmake.patch
@@ -0,0 +1,20 @@
+diff --git a/cmake/SetCompilerFlags.cmake b/cmake/SetCompilerFlags.cmake
+index 8e83390..bd734f0 100644
+--- a/cmake/SetCompilerFlags.cmake
++++ b/cmake/SetCompilerFlags.cmake
+@@ -98,13 +98,13 @@ function(add_compile_flags target)
+       endif()
+     endif()
+     # Support address space layout randomization (ASLR)
+-    if(NOT (MINGW OR CMAKE_C_COMPILER_ID STREQUAL "AppleClang"))
++    if(NOT (MINGW OR CMAKE_C_COMPILER_ID STREQUAL "AppleClang" OR ((CMAKE_SYSTEM_NAME MATCHES Darwin) AND (CMAKE_C_COMPILER_ID MATCHES Clang))))
+       target_compile_options(${target} PRIVATE -fPIE)
+       target_link_options(${target} PRIVATE -fPIE -pie)
+       target_link_options(${target} PRIVATE -Wl,-z,relro)
+       target_link_options(${target} PRIVATE -Wl,-z,now)
+       target_link_options(${target} PRIVATE -Wl,-z,noexecstack)
+-    endif(NOT (MINGW OR CMAKE_C_COMPILER_ID STREQUAL "AppleClang"))
++    endif(NOT (MINGW OR CMAKE_C_COMPILER_ID STREQUAL "AppleClang" OR ((CMAKE_SYSTEM_NAME MATCHES Darwin) AND (CMAKE_C_COMPILER_ID MATCHES Clang))))
+     target_link_options(${target} PRIVATE -fstack-check)
+     add_compile_flag_to_targets(${target})
+   endif(MSVC)
diff --git a/pkgs/development/tools/osslsigncode/default.nix b/pkgs/development/tools/osslsigncode/default.nix
index 212a710de6e2..b0407c96eec1 100644
--- a/pkgs/development/tools/osslsigncode/default.nix
+++ b/pkgs/development/tools/osslsigncode/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, autoreconfHook
+, cmake
 , pkg-config
 , curl
 , openssl
@@ -9,16 +9,18 @@
 
 stdenv.mkDerivation rec {
   pname = "osslsigncode";
-  version = "2.3";
+  version = "2.5";
 
   src = fetchFromGitHub {
     owner = "mtrojnar";
     repo = pname;
     rev = version;
-    sha256 = "sha256-KJyGDrT3dr8DfjfRrWIENoBFuiWrgQx4qz1V+mT8/yI=";
+    sha256 = "sha256-33uT9PFD1YEIMzifZkpbl2EAoC98IsM72K4rRjDfh8g=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  patches = [ ./darwin-cmake.patch ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [ curl openssl ];
 
