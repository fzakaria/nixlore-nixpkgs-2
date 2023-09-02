From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.blspy: 1.0.16 -> 2.0.2
Date: Sat, 02 Sep 2023 09:26:04 +0000
Message-ID: <252913.patch.ac36ab1f41b0@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913/commits/ac36ab1f41b0e6ba5a301b3f6bbcd8082ffdb4f2
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blspy/default.nix          | 18 ++++----
 .../blspy/dont_fetch_dependencies.patch       | 46 ++++++++++---------
 2 files changed, 33 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
index 929f1c90b7ce7..03dc30f0fbbef 100644
--- a/pkgs/development/python-modules/blspy/default.nix
+++ b/pkgs/development/python-modules/blspy/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "blspy";
-  version = "1.0.16";
+  version = "2.0.2";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XABdS6CCUJpZ9N1Vra078V0HoDU32u1l3yz96ZKHwFc=";
+    hash = "sha256-mxLWhfPBBNP+D682GPa4JCctExuOo4QxkK1nBhhzZ3U=";
   };
 
   patches = [
@@ -26,11 +26,11 @@ buildPythonPackage rec {
     (substituteAll {
       src = ./dont_fetch_dependencies.patch;
       pybind11_src = pybind11.src;
-      relic_src = fetchFromGitHub {
-        owner = "Chia-Network";
-        repo = "relic";
-        rev = "215c69966cb78b255995f0ee9c86bbbb41c3c42b"; # pinned by blspy
-        hash = "sha256-wivK18Cp7BMZJvrYxJgSHInRZgFgsgSzd0YIy5IWoYA=";
+      blst_src = fetchFromGitHub {
+        owner = "supranational";
+        repo = "blst";
+        rev = "6b837a0921cf41e501faaee1976a4035ae29d893"; # pinned by blspy
+        hash = "sha256-6iNpxaMRy438XoC0wk/c/tInNg1I0VuyGFV9sUFk5sc=";
       };
       sodium_src = fetchFromGitHub {
         owner = "AmineKhaldi";
@@ -42,8 +42,8 @@ buildPythonPackage rec {
       catch2_src = fetchFromGitHub {
         owner = "catchorg";
         repo = "Catch2";
-        rev = "v3.0.0-preview5"; # pinned by blspy
-        hash = "sha256-IQ1yGZo3nKHTqScUoq3i3Njxqvk7uW8hQ3GT0/SxGaw=";
+        rev = "v3.3.2"; # pinned by blspy
+        hash = "sha256-t/4iCrzPeDZNNlgibVqx5rhe+d3lXwm1GmBMDDId0VQ=";
       };
     })
   ];
diff --git a/pkgs/development/python-modules/blspy/dont_fetch_dependencies.patch b/pkgs/development/python-modules/blspy/dont_fetch_dependencies.patch
index 6acc6f878f51a..73f6af1a99bee 100644
--- a/pkgs/development/python-modules/blspy/dont_fetch_dependencies.patch
+++ b/pkgs/development/python-modules/blspy/dont_fetch_dependencies.patch
@@ -1,41 +1,43 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7922652..d85b058 100644
+index cda04d1..9d42fc9 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -31,29 +31,18 @@ set(CMAKE_MODULE_PATH
+@@ -38,31 +38,16 @@ set(CMAKE_MODULE_PATH
  include(FetchContent)
  
  FetchContent_Declare(Sodium
 -  GIT_REPOSITORY https://github.com/AmineKhaldi/libsodium-cmake.git
+-
 -  # Latest commit at the moment this was added here
 -  # Anchored to libsodium v1.0.18
 -  GIT_TAG f73a3fe1afdc4e37ac5fe0ddd401bf521f6bba65
-+  URL /nix/store/2nj48a8vb7rzxhwaigdcpa0yyax7yrv7-source
++  URL @sodium_src@
  )
  set(SODIUM_PCH "on" CACHE STRING "")
  set(SODIUM_DISABLE_TESTS "on" CACHE STRING "")
  set(SODIUM_CHIA_MINIMAL "on" CACHE STRING "")
  FetchContent_MakeAvailable(Sodium)
  
--if (DEFINED ENV{RELIC_MAIN})
--  set(RELIC_GIT_TAG "origin/main")
+-if (DEFINED ENV{BLST_MAIN})
+-  set(BLST_GIT_TAG "origin/master")
 -else ()
--  # This is currently anchored to upstream aecdcae7956f542fbee2392c1f0feb0a8ac41dc5
--  set(RELIC_GIT_TAG "215c69966cb78b255995f0ee9c86bbbb41c3c42b")
+-  # This is currently anchored to upstream 6b837a0921cf41e501faaee1976a4035ae29d893 dated 2023-06-16
+-  set(BLST_GIT_TAG "6b837a0921cf41e501faaee1976a4035ae29d893")
 -endif ()
+-set(BLST_REPOSITORY "https://github.com/supranational/blst.git")
+-
+-message(STATUS "blst will be built from: ${BLST_GIT_TAG} and repository ${BLST_REPOSITORY}")
 -
- message(STATUS "Relic will be built from: ${RELIC_GIT_TAG}")
- 
  FetchContent_Declare(
-   relic
--  GIT_REPOSITORY https://github.com/Chia-Network/relic.git
--  GIT_TAG ${RELIC_GIT_TAG}
-+  SOURCE_DIR /nix/store/6r9v1cmmy535q2y0pk0bkjh3ppyzb2ch-source
+   blst
+-  GIT_REPOSITORY ${BLST_REPOSITORY}
+-  GIT_TAG ${BLST_GIT_TAG}
++  URL @blst_src@
  )
+ FetchContent_MakeAvailable(blst)
  
- # Relic related options
 diff --git a/python-bindings/CMakeLists.txt b/python-bindings/CMakeLists.txt
-index 2e331c3..d9aa940 100644
+index 0e77050..3cb6187 100644
 --- a/python-bindings/CMakeLists.txt
 +++ b/python-bindings/CMakeLists.txt
 @@ -1,8 +1,7 @@
@@ -43,22 +45,22 @@ index 2e331c3..d9aa940 100644
  FetchContent_Declare(
    pybind11
 -  GIT_REPOSITORY https://github.com/pybind/pybind11.git
--  GIT_TAG        v2.10.0
-+  SOURCE_DIR @pybind11_src@
+-  GIT_TAG v2.10.0
++  URL @pybind11_src@
  )
- FetchContent_MakeAvailable(pybind11 relic)
+ FetchContent_MakeAvailable(pybind11)
  
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 3164f7f..15a955e 100644
+index 5d35c78..34192d5 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -37,8 +37,7 @@ install(FILES $<TARGET_FILE:bls> DESTINATION lib)
+@@ -60,8 +60,7 @@ install(FILES $<TARGET_FILE:bls> DESTINATION lib)
  if(BUILD_BLS_TESTS)
    FetchContent_Declare(
      Catch2
 -    GIT_REPOSITORY https://github.com/catchorg/Catch2.git
--    GIT_TAG        v3.0.0-preview5
+-    GIT_TAG v3.3.2
 +    URL @catch2_src@
    )
    FetchContent_MakeAvailable(Catch2)
-   add_executable(runtest test.cpp)
+   find_package(Threads REQUIRED)
