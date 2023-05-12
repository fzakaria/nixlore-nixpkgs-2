From: "Deadbeef" <ent3rm4n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huggle: 3.4.10 -> 3.4.12
Date: Fri, 12 May 2023 11:48:42 +0000
Message-ID: <231460.patch.ee29d7be2a6b@nixpkgs.nixlore.dev>
In-Reply-To: <231460@nixpkgs.nixlore.dev>
References: <231460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231460/commits/ee29d7be2a6b7f268fdec30cd610ccc55ca3b59c
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/huggle/00-remove-third-party.patch     | 17 +++--------------
 pkgs/applications/misc/huggle/default.nix       |  4 ++--
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/huggle/00-remove-third-party.patch b/pkgs/applications/misc/huggle/00-remove-third-party.patch
index e1295e5f54fa..9d7b80063af8 100644
--- a/pkgs/applications/misc/huggle/00-remove-third-party.patch
+++ b/pkgs/applications/misc/huggle/00-remove-third-party.patch
@@ -1,8 +1,8 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index a37976e..5669366 100644
+index b7530e8f..af94a62d 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -59,16 +59,12 @@ if(NOT MINGW AND WIN32)
+@@ -59,8 +59,7 @@ if(NOT MINGW AND WIN32)
      set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_CURRENT_BINARY_DIR}/Debug)
  endif()
  
@@ -11,15 +11,4 @@ index a37976e..5669366 100644
 +include_directories(@libirc_includes@)
  
  # YAML
--option(YAML_CPP_BUILD_TOOLS "Disable tests" OFF)
--option(YAML_CPP_BUILD_TESTS "Enable testing" OFF)
--option(YAML_CPP_BUILD_TOOLS "Enable parse tools" OFF)
--option(BUILD_SHARED_LIBS "Build as shared" ON)
--include_directories("3rd/yaml-cpp/include/")
--add_subdirectory(3rd/yaml-cpp)
-+find_package(YAML-CPP 0.6.3 QUIET)
-+include_directories(YAML_CPP_INCLUDE_DIR)
-+
- if (HUGGLE_EXT)
-     if(NOT MINGW AND WIN32)
-         set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_CURRENT_BINARY_DIR}/Release/extensions)
+ find_package(YAML-CPP 0.6.3 QUIET)
diff --git a/pkgs/applications/misc/huggle/default.nix b/pkgs/applications/misc/huggle/default.nix
index 327457a017b3..a136f1f678ae 100644
--- a/pkgs/applications/misc/huggle/default.nix
+++ b/pkgs/applications/misc/huggle/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "huggle";
-  version = "3.4.10";
+  version = "3.4.12";
 
   src = fetchFromGitHub {
     owner = "huggle";
     repo = "huggle3-qt-lx";
     rev = version;
-    sha256 = "UzoX4kdzYU50W0MUhfpo0HaSfvG3eINNC8u5t/gKuqI=";
+    sha256 = "scNGmMVZ6z9FTQuZCdwRYk0WP5qKfdb/M9Co8TbiMDE=";
     fetchSubmodules = true;
   };
 
