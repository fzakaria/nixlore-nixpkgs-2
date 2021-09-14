From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrow-cpp_4: formatting
Date: Tue, 14 Sep 2021 00:01:36 +0000
Message-ID: <137707.patch.ae883b464e7c@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707/commits/ae883b464e7c840dc0ea0ea2727f88008bbe86b3
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/arrow-cpp/4.nix       | 6 ++----
 pkgs/development/libraries/arrow-cpp/default.nix | 3 +--
 pkgs/development/libraries/arrow-cpp/generic.nix | 6 +++---
 3 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/4.nix b/pkgs/development/libraries/arrow-cpp/4.nix
index b71967b4beb4..796fcee3166c 100644
--- a/pkgs/development/libraries/arrow-cpp/4.nix
+++ b/pkgs/development/libraries/arrow-cpp/4.nix
@@ -19,14 +19,12 @@ callPackage ./generic.nix (args // {
   };
 
   arrow-jemalloc = fetchurl {
-    url =
-      "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";
+    url = "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";
     hash = "sha256-NDMOXOJ2CZ4uiVDZM121qHVomkxqVnUe87HYxTf4h/Y=";
   };
 
   arrow-mimalloc = fetchurl {
-    url =
-      "https://github.com/microsoft/mimalloc/archive/v1.6.4.tar.gz";
+    url = "https://github.com/microsoft/mimalloc/archive/v1.6.4.tar.gz";
     hash = "sha256-+mFrGudrVY7DjEEcWa+lK1lj1+escFUZVeBgchLYCq0=";
   };
 })
diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 2600738269cc..77cd07515f42 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -31,8 +31,7 @@ callPackage ./generic.nix (args // {
     # From
     # ./cpp/cmake_modules/ThirdpartyToolchain.cmake
     # ./cpp/thirdparty/versions.txt
-    url =
-      "https://github.com/microsoft/mimalloc/archive/v1.7.2.tar.gz";
+    url = "https://github.com/microsoft/mimalloc/archive/v1.7.2.tar.gz";
     hash = "sha256-sZEuNUVlpLaYQQ91g8D4OTSm27Ot5Uq33csVaTIJNr0=";
   };
 })
diff --git a/pkgs/development/libraries/arrow-cpp/generic.nix b/pkgs/development/libraries/arrow-cpp/generic.nix
index 8ef39049fe48..483b8d9f3e3e 100644
--- a/pkgs/development/libraries/arrow-cpp/generic.nix
+++ b/pkgs/development/libraries/arrow-cpp/generic.nix
@@ -34,12 +34,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  inherit version;
   pname = "arrow-cpp";
+  inherit version;
 
   src = fetchurl {
-    url =
-      "mirror://apache/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";
+    url = "mirror://apache/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";
     hash = srcHash;
   };
   sourceRoot = "apache-arrow-${version}/cpp";
@@ -57,6 +56,7 @@ stdenv.mkDerivation rec {
     autoconf # for vendored jemalloc
     flatbuffers
   ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
+
   buildInputs = [
     boost
     brotli
