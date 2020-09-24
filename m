From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avy: 2017.10.16 -> 2019.05.01
Date: Thu, 24 Sep 2020 12:25:20 +0000
Message-ID: <98643.patch.98ad9a3aa002@nixpkgs.nixlore.dev>
In-Reply-To: <98643@nixpkgs.nixlore.dev>
References: <98643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98643/commits/98ad9a3aa0023abbd698b7cd0173f7c2b7c49e88
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 40722346b81d28e9040a38ba44df6e49dbc80d3e)
---
 .../logic/avy/0001-no-static-boost-libs.patch        | 12 ------------
 pkgs/applications/science/logic/avy/default.nix      | 12 ++++--------
 2 files changed, 4 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/avy/0001-no-static-boost-libs.patch

diff --git a/pkgs/applications/science/logic/avy/0001-no-static-boost-libs.patch b/pkgs/applications/science/logic/avy/0001-no-static-boost-libs.patch
deleted file mode 100644
index a53142faba66..000000000000
--- a/pkgs/applications/science/logic/avy/0001-no-static-boost-libs.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/avy/CMakeLists.txt b/avy/CMakeLists.txt
-index 5913076..b0453b5 100644
---- a/avy/CMakeLists.txt
-+++ b/avy/CMakeLists.txt
-@@ -23,7 +23,6 @@ if (CUSTOM_BOOST_ROOT)
-   set (Boost_NO_SYSTEM_PATHS "ON")
- endif()
- 
--set (Boost_USE_STATIC_LIBS ON)
- find_package (Boost 1.46.1 REQUIRED program_options)
- IF (Boost_FOUND)
-   include_directories (${Boost_INCLUDE_DIRS})
diff --git a/pkgs/applications/science/logic/avy/default.nix b/pkgs/applications/science/logic/avy/default.nix
index 78ed641a809a..6b48c1e34488 100644
--- a/pkgs/applications/science/logic/avy/default.nix
+++ b/pkgs/applications/science/logic/avy/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchgit, cmake, zlib, boost }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "avy";
-  version = "2017.10.16";
+  version = "2019.05.01"; # date of cav19 tag
 
   src = fetchgit {
     url    = "https://bitbucket.org/arieg/extavy";
-    rev    = "c75c83379c38d6ea1046d0caee95aef77283ffe3";
-    sha256 = "0zcycnypg4q5g710bnkjpycaawmibc092vmyhgfbixkgq9fb5lfh";
+    rev    = "cav19";
+    sha256 = "0qdzy9srxp5f38x4dbb3prnr9il6cy0kz80avrvd7fxqzy7wdlwy";
     fetchSubmodules = true;
   };
 
@@ -31,10 +31,6 @@ stdenv.mkDerivation {
     patch -p1 -d glucose -i ${./glucose-fenv.patch}
   '';
 
-  patches =
-    [ ./0001-no-static-boost-libs.patch
-    ];
-
   installPhase = ''
     mkdir -p $out/bin
     cp avy/src/{avy,avybmc} $out/bin/
