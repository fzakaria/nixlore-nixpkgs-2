From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bsatool2: init at 2.0.1
Date: Sun, 06 Nov 2022 18:24:59 +0000
Message-ID: <199879.patch.80b94389120e@nixpkgs.nixlore.dev>
In-Reply-To: <199879@nixpkgs.nixlore.dev>
References: <199879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199879/commits/80b94389120e6fe1f8f40cfaf847dbd1f9e98aca
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/bsatool2/default.nix      | 27 +++++++++++++++++
 pkgs/games/bsatool2/local_deps.patch | 43 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/games/bsatool2/default.nix
 create mode 100644 pkgs/games/bsatool2/local_deps.patch

diff --git a/pkgs/games/bsatool2/default.nix b/pkgs/games/bsatool2/default.nix
new file mode 100644
index 000000000000..6ec89f911994
--- /dev/null
+++ b/pkgs/games/bsatool2/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchFromGitLab, lz4, openssl, argparse, zstr, zlib, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "bsatool2";
+  version = "2.0.1";
+
+  src = fetchFromGitLab {
+    owner = "bmwinger";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3t/82b6hc8P+C5Dk1YPiMBIIMGO3wHXkhC5ZqgkJQq8=";
+  };
+
+  patches = [ ./local_deps.patch ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ lz4 openssl argparse zstr zlib ];
+
+  checkPhase = "bsatool2 --help";
+
+  meta = with lib; {
+    description = "A version of OpenMW's bsatool which supports the creation of bsa files from the later Bethesda games.";
+    homepage = "https://gitlab.com/bmwinger/bsatool2";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ marius851000 ];
+  };
+}
diff --git a/pkgs/games/bsatool2/local_deps.patch b/pkgs/games/bsatool2/local_deps.patch
new file mode 100644
index 000000000000..312ce5b3e62f
--- /dev/null
+++ b/pkgs/games/bsatool2/local_deps.patch
@@ -0,0 +1,43 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b410c6f..6920160 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -10,12 +10,7 @@ find_package(LZ4 REQUIRED)
+ include_directories(${LZ4_INCLUDE_DIR})
+ find_package(OpenSSL REQUIRED COMPONENTS SSL)
+ 
+-include(FetchContent)
+-FetchContent_Declare(argparse
+-    GIT_REPOSITORY https://github.com/p-ranav/argparse.git
+-    GIT_TAG	   "v2.6"
+-)
+-FetchContent_MakeAvailable(argparse)
++find_package(argparse REQUIRED)
+ 
+ # Main executable
+ add_executable(bsatool2 bsatool.cpp)
+@@ -24,7 +19,6 @@ add_subdirectory(components)
+ 
+ target_link_libraries(bsatool2
+   components
+-  argparse
+ )
+ 
+ install(TARGETS bsatool2 DESTINATION bin)
+diff --git a/components/CMakeLists.txt b/components/CMakeLists.txt
+index 2ae8c64..222ab19 100644
+--- a/components/CMakeLists.txt
++++ b/components/CMakeLists.txt
+@@ -1,11 +1,6 @@
+ project (Components)
+ 
+-include(FetchContent)
+-FetchContent_Declare(ZStrGitRepo
+-  GIT_REPOSITORY    "https://github.com/mateidavid/zstr"
+-  GIT_TAG           "v1.0.6"
+-)
+-FetchContent_MakeAvailable(ZStrGitRepo)
++find_package(zstr REQUIRED)
+ 
+ add_library(components STATIC bsa/bsa_file.cpp bsa/memorystream.cpp
+     files/constrainedfilestream.cpp files/lowlevelfile.cpp)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa79c4cddc13..a7321129bf3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33840,6 +33840,8 @@ with pkgs;
 
   brutalmaze = callPackage ../games/brutalmaze { };
 
+  bsatool2 = callPackage ../games/bsatool2 { };
+
   bsdgames = callPackage ../games/bsdgames { };
 
   btanks = callPackage ../games/btanks { };
