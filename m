From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfslicer: unvendor dependencies
Date: Wed, 17 Mar 2021 12:15:02 +0000
Message-ID: <116617.patch.2e8459c78c0b@nixpkgs.nixlore.dev>
In-Reply-To: <116617@nixpkgs.nixlore.dev>
References: <116617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116617/commits/2e8459c78c0bdd43405107aaa6fcc97c9fc822b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfslicer/default.nix  | 13 ++++++-
 .../misc/pdfslicer/unvendor.patch             | 34 +++++++++++++++++++
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/pdfslicer/unvendor.patch

diff --git a/pkgs/applications/misc/pdfslicer/default.nix b/pkgs/applications/misc/pdfslicer/default.nix
index 31bc47140159..ff47a6e977d8 100644
--- a/pkgs/applications/misc/pdfslicer/default.nix
+++ b/pkgs/applications/misc/pdfslicer/default.nix
@@ -6,10 +6,14 @@
 , intltool
 , pkg-config
 , wrapGAppsHook
+, fmt
 , gtkmm3
 , libuuid
+, microsoft_gsl
 , poppler
 , qpdf
+, range-v3
+, spdlog
 }:
 
 stdenv.mkDerivation rec {
@@ -20,10 +24,13 @@ stdenv.mkDerivation rec {
     owner = "junrrein";
     repo = "pdfslicer";
     rev = "v${version}";
-    fetchSubmodules = true;
     sha256 = "0sja0ddd9c8wjjpzk2ag8q1lxpj09adgmhd7wnsylincqnj2jyls";
   };
 
+  patches = [
+    ./unvendor.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     gettext
@@ -33,10 +40,14 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    fmt.dev
     gtkmm3
     libuuid
+    microsoft_gsl
     poppler
     qpdf
+    range-v3
+    spdlog.dev
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/pdfslicer/unvendor.patch b/pkgs/applications/misc/pdfslicer/unvendor.patch
new file mode 100644
index 000000000000..4c21d3c99bb5
--- /dev/null
+++ b/pkgs/applications/misc/pdfslicer/unvendor.patch
@@ -0,0 +1,34 @@
+diff --git a/third-party/CMakeLists.txt b/third-party/CMakeLists.txt
+index 31fc934..16c2f42 100644
+--- a/third-party/CMakeLists.txt
++++ b/third-party/CMakeLists.txt
+@@ -1,13 +1,13 @@
+ add_subdirectory (adda25-threadpool)
+ add_subdirectory (catch2)
+-add_subdirectory (fmtlib)
+-add_subdirectory (GSL)
++find_package (fmt REQUIRED)
++find_package (Microsoft.GSL REQUIRED)
+ add_subdirectory (LouisCharlesC-safe)
+-add_subdirectory (spdlog)
++find_package (spdlog REQUIRED)
+ add_subdirectory (stduuid)
+ 
+ set (RANGE_V3_TESTS OFF)
+ set (RANGE_V3_EXAMPLES OFF)
+ set (RANGE_V3_PERF OFF)
+ set (RANGE_V3_HEADER_CHECKS OFF)
+-add_subdirectory (range-v3)
++find_package (range-v3 REQUIRED)
+diff --git a/third-party/stduuid/CMakeLists.txt b/third-party/stduuid/CMakeLists.txt
+index b785a64..db1eeb4 100644
+--- a/third-party/stduuid/CMakeLists.txt
++++ b/third-party/stduuid/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ add_library (stduuid INTERFACE)
+ target_include_directories (stduuid INTERFACE ${CMAKE_CURRENT_SOURCE_DIR})
+-target_link_libraries (stduuid INTERFACE GSL)
++target_link_libraries (stduuid INTERFACE Microsoft.GSL)
+ 
+ # FIXME: In Apple platforms, we need to link against CoreFoundation
+ if (NOT WIN32)
