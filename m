From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] progress
Date: Sun, 14 Aug 2022 13:37:50 +0000
Message-ID: <186658.patch.731007c1886d@nixpkgs.nixlore.dev>
In-Reply-To: <186658@nixpkgs.nixlore.dev>
References: <186658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186658/commits/731007c1886dc0c32028e3d700052d7eef75a792
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../blockchains/bladebit/default.nix          | 56 +++++++++++++++++
 .../blockchains/bladebit/find_bls.patch       | 24 ++++++++
 .../libraries/bls-signatures/default.nix      | 60 +++++++++++++++++++
 .../dont_fetch_dependencies.patch             | 36 +++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 6 files changed, 186 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bladebit/default.nix
 create mode 100644 pkgs/applications/blockchains/bladebit/find_bls.patch
 create mode 100644 pkgs/development/libraries/bls-signatures/default.nix
 create mode 100644 pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f5ec01fab6bb..c7dd4db2a9fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -241,6 +241,12 @@
     githubId = 13504599;
     name = "Adam Boseley";
   };
+  abueide = {
+      email = "andrea@abueide.com";
+      github = "abueide";
+      githubId = 19354425;
+      name = "Andrea Bueide";
+    };
   abuibrahim = {
     email = "ruslan@babayev.com";
     github = "abuibrahim";
diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
new file mode 100644
index 000000000000..f7417382d19a
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, cmake , numactl, bls-signatures
+, substituteAll
+}:
+
+stdenv.mkDerivation {
+  pname = "bladebit";
+  version = "2.0.0-alpha2";
+
+  src = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = "bladebit";
+    rev = "904003341e78edc7554be13d2d9c91b5aaf03d26";
+    sha256 = "sha256-xEzOmeXvTa6emzlWCs8rgAY8JMxOHeRBqmaOFh2rzGc=";
+    fetchSubmodules = true;
+  };
+
+  patchFlags = [ "--binary" ];
+  patches = [
+    # prevent CMake from trying to get libraries on the Internet
+    ./find_bls.patch
+  ];
+
+  nativeBuildInputs = [ cmake numactl ];
+
+  buildInputs = [
+    bls-signatures
+  ];
+
+
+  CXXFLAGS = "-O3 -fmax-errors=1";
+    cmakeFlags = [
+      "-DARITH=easy"
+      "-DBUILD_BLS_PYTHON_BINDINGS=false"
+      "-DBUILD_BLS_TESTS=false"
+      "-DBUILD_BLS_BENCHMARKS=false"
+    ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 bladebit $out/bin/bladebit
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Chia-Network/bladebit";
+    description = "BladeBit - Fast Chia (XCH) k32-only Plotter";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abueide ];
+  };
+}
diff --git a/pkgs/applications/blockchains/bladebit/find_bls.patch b/pkgs/applications/blockchains/bladebit/find_bls.patch
new file mode 100644
index 000000000000..b9ba3df6a6d1
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/find_bls.patch
@@ -0,0 +1,24 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 66cc8a4..0358f9b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -37,18 +37,11 @@ set(CMAKE_MODULE_PATH
+ set(platform_libs)
+ 
+ # BLS
+-include(FetchContent)
+-
+-FetchContent_Declare(
+-  bls
+-  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
+-  GIT_TAG        1.0.10
+-)
++find_library(bls NAMES bls-signatures)
+ 
+ set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
+ set(BUILD_BLS_TESTS "0" CACHE STRING "")
+ set(BUILD_BLS_BENCHMARKS "0" CACHE STRING "")
+-FetchContent_MakeAvailable(bls)
+ 
+ # Threads
+ find_package(Threads REQUIRED)
diff --git a/pkgs/development/libraries/bls-signatures/default.nix b/pkgs/development/libraries/bls-signatures/default.nix
new file mode 100644
index 000000000000..6649121b6676
--- /dev/null
+++ b/pkgs/development/libraries/bls-signatures/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, cmake, gmp, libsodium
+, substituteAll
+}:
+
+stdenv.mkDerivation {
+  pname = "bls-signatures";
+  version = "1.0.14";
+
+  src = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = "bls-signatures";
+    rev = "1.0.14";
+    sha256 = "sha256-nUBvjCjhQ6GSO8GBZ0oFAGWoR+lclk/vgu2uJRzhYNw=";
+    fetchSubmodules = true;
+  };
+
+patches = [
+    # prevent CMake from trying to get libraries on the Internet
+    (substituteAll {
+      src = ./dont_fetch_dependencies.patch;
+      relic_src = fetchFromGitHub {
+        owner = "Chia-Network";
+        repo = "relic";
+        rev = "1d98e5abf3ca5b14fd729bd5bcced88ea70ecfd7";
+        hash = "sha256-IfTD8DvTEXeLUoKe4Ejafb+PEJW5DV/VXRYuutwGQHU=";
+      };
+      sodium_src = fetchFromGitHub {
+        owner = "AmineKhaldi";
+        repo = "libsodium-cmake";
+        rev = "f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65"; # pinned by upstream
+        sha256 = "sha256-lGz7o6DQVAuEc7yTp8bYS2kwjzHwGaNjugDi1ruRJOA=";
+        fetchSubmodules = true;
+      };
+    })
+  ];
+
+
+  nativeBuildInputs = [ cmake gmp ];
+
+  buildInputs = [ libsodium ];
+
+  CXXFLAGS = "-O3 -fmax-errors=1";
+  cmakeFlags = [
+    "-DARITH=easy"
+    "-DBUILD_BLS_PYTHON_BINDINGS=false"
+    "-DBUILD_BLS_TESTS=false"
+    "-DBUILD_BLS_BENCHMARKS=false"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Chia-Network/bls-signatures";
+    description = "BLS signatures in C++, using the relic toolkit BLS12-381";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abueide ];
+  };
+}
diff --git a/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
new file mode 100644
index 000000000000..76008a523c56
--- /dev/null
+++ b/pkgs/development/libraries/bls-signatures/dont_fetch_dependencies.patch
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3c097f739ca..a7a154cab5fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2904,6 +2904,8 @@ with pkgs;
 
   blitz = callPackage ../development/libraries/blitz { };
 
+  bls-signatures = callPackage ../development/libraries/bls-signatures { };
+
   blockbook = callPackage ../servers/blockbook { };
 
   blockhash = callPackage ../tools/graphics/blockhash { };
@@ -31976,6 +31978,8 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
+  bladebit = callPackage ../applications/blockchains/bladebit { };
+
   cgminer = callPackage ../applications/blockchains/cgminer { };
 
   chia = callPackage ../applications/blockchains/chia { };
