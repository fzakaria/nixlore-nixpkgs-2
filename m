From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.chiapos: 1.0.11 -> 2.0.2
Date: Sat, 02 Sep 2023 09:26:06 +0000
Message-ID: <252913.patch.36248560bdd0@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913/commits/36248560bdd08a1d077c8cbb83d88cc692143bb9
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chiapos/default.nix        | 14 ++++++++++---
 .../chiapos/dont_fetch_dependencies.patch     | 20 +++++++++++++++----
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/chiapos/default.nix b/pkgs/development/python-modules/chiapos/default.nix
index 501a8f543b2b5..f6b1beb646b14 100644
--- a/pkgs/development/python-modules/chiapos/default.nix
+++ b/pkgs/development/python-modules/chiapos/default.nix
@@ -3,6 +3,8 @@
 , substituteAll
 , buildPythonPackage
 , fetchPypi
+, fetchFromGitHub
+, bladebit
 , catch2
 , cmake
 , cxxopts
@@ -16,12 +18,12 @@
 
 buildPythonPackage rec {
   pname = "chiapos";
-  version = "1.0.11";
+  version = "2.0.2";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TMRf9549z3IQzGt5c53Rk1Vq3tdrpZ3Pqc8jhj4AKzo=";
+    hash = "sha256-YY7GPgifMMeHxlW9sIA+youj+XTMu9zNDBeP5hR5sUY=";
   };
 
   patches = [
@@ -29,8 +31,14 @@ buildPythonPackage rec {
     (substituteAll {
       src = ./dont_fetch_dependencies.patch;
       inherit cxxopts ghc_filesystem;
-      catch2_src = catch2.src;
+      bladebit = bladebit.src;
       pybind11_src = pybind11.src;
+      catch2_src = fetchFromGitHub {
+        owner = "catchorg";
+        repo = "Catch2";
+        rev = "v3.3.2"; # pinned by src
+        hash = "sha256-t/4iCrzPeDZNNlgibVqx5rhe+d3lXwm1GmBMDDId0VQ=";
+      };
     })
   ];
 
diff --git a/pkgs/development/python-modules/chiapos/dont_fetch_dependencies.patch b/pkgs/development/python-modules/chiapos/dont_fetch_dependencies.patch
index 86dfad747d851..cb8f53e266aa7 100644
--- a/pkgs/development/python-modules/chiapos/dont_fetch_dependencies.patch
+++ b/pkgs/development/python-modules/chiapos/dont_fetch_dependencies.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index d1dd25d..96abc65 100644
+index 207aacc..e6a6f5a 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -21,23 +21,20 @@ include(${CMAKE_INSTALL_PREFIX}/share/cmake/pybind11/pybind11Config.cmake)
+@@ -21,16 +21,14 @@ include(${CMAKE_INSTALL_PREFIX}/share/cmake/pybind11/pybind11Config.cmake)
  else()
  FetchContent_Declare(
    pybind11-src
@@ -21,6 +21,18 @@ index d1dd25d..96abc65 100644
  )
  FetchContent_MakeAvailable(cxxopts)
  
+@@ -45,8 +43,7 @@ endif()
+ if (${CP_BUILD_BLADEBIT_HARVESTER})
+   FetchContent_Declare(
+     bladebit
+-    GIT_REPOSITORY https://github.com/Chia-Network/bladebit.git
+-    GIT_TAG        cuda-compression
++    SOURCE_DIR @bladebit_src@
+   )
+ 
+   set(BB_HARVESTER_ONLY ON)
+@@ -56,8 +53,7 @@ endif()
+ 
  FetchContent_Declare(
    gulrak
 -  GIT_REPOSITORY https://github.com/gulrak/filesystem.git
@@ -29,12 +41,12 @@ index d1dd25d..96abc65 100644
  )
  FetchContent_MakeAvailable(gulrak)
  
-@@ -150,8 +147,7 @@ ENDIF()
+@@ -174,8 +170,7 @@ ENDIF()
  
  FetchContent_Declare(
    Catch2
 -  GIT_REPOSITORY https://github.com/catchorg/Catch2.git
--  GIT_TAG        v2.13.7
+-  GIT_TAG        v3.3.2
 +  SOURCE_DIR     @catch2_src@
  )
  FetchContent_MakeAvailable(Catch2)
