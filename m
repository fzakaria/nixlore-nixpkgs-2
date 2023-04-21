From: "Christoph Herzog" <chris@theduke.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 22.8.5.29 -> 23.3.1.2823
Date: Fri, 21 Apr 2023 23:44:13 +0000
Message-ID: <227520.patch.85c182b9cef9@nixpkgs.nixlore.dev>
In-Reply-To: <227520@nixpkgs.nixlore.dev>
References: <227520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227520/commits/85c182b9cef9b6f02b6ebf0c8a8e2e41e9fe81d0
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade clickhouse

Closes #227435
---
 pkgs/servers/clickhouse/default.nix | 86 ++++++++++++++++++++++++-----
 1 file changed, 71 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index 6c0d6064c98e..9607e5bba30a 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -1,31 +1,83 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libtool, llvm-bintools, ninja
-, boost, brotli, capnproto, cctz, clang-unwrapped, double-conversion
-, icu, jemalloc, libcpuid, libxml2, lld, llvm, lz4, libmysqlclient, openssl, perl
-, poco, protobuf, python3, rapidjson, re2, rdkafka, readline, sparsehash, unixODBC
-, xxHash, zstd
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libtool
+, ninja
+, boost
+, brotli
+, capnproto
+, cctz
+, double-conversion
+, icu
+, jemalloc
+, libcpuid
+, libxml2
+, lld
+, lz4
+, libmysqlclient
+, openssl
+, perl
+, poco
+, protobuf
+, python3
+, rapidjson
+, re2
+, rdkafka
+, readline
+, sparsehash
+, unixODBC
+, llvmPackages_15
+, xxHash
+, zstd
+, yasm
 , nixosTests
+, ...
 }:
 
 stdenv.mkDerivation rec {
   pname = "clickhouse";
-  version = "22.8.16.32";
+  version = "23.3.2.37";
 
   broken = stdenv.buildPlatform.is32bit; # not supposed to work on 32-bit https://github.com/ClickHouse/ClickHouse/pull/23959#issuecomment-835343685
 
   src = fetchFromGitHub {
-    owner  = "ClickHouse";
-    repo   = "ClickHouse";
-    rev    = "v${version}-lts";
+    owner = "ClickHouse";
+    repo = "ClickHouse";
+    rev = "v${version}-lts";
     fetchSubmodules = true;
-    sha256 = "sha256-LArHbsu2iaEP+GrCxdTrfpGDDfwcg1mlvbAceXNZyz8=";
+    sha256 = "sha256-t6aW3wYmD4UajVaUhIE96wCqr6JbOtoBt910nD9IVsk=";
   };
 
-  nativeBuildInputs = [ cmake libtool llvm-bintools ninja ];
+  nativeBuildInputs = [ cmake libtool llvmPackages_15.bintools llvmPackages_15.llvm llvmPackages_15.clang ninja ];
   buildInputs = [
-    boost brotli capnproto cctz clang-unwrapped double-conversion
-    icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
-    poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
-    xxHash zstd
+    yasm
+    llvmPackages_15.llvm
+    llvmPackages_15.clang-unwrapped
+    boost
+    brotli
+    capnproto
+    cctz
+    double-conversion
+    icu
+    jemalloc
+    libxml2
+    lld
+    lz4
+    libmysqlclient
+    openssl
+    perl
+    poco
+    protobuf
+    python3
+    rapidjson
+    re2
+    rdkafka
+    readline
+    sparsehash
+    unixODBC
+    xxHash
+    zstd
   ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
 
   postPatch = ''
@@ -50,6 +102,10 @@ stdenv.mkDerivation rec {
     "-USE_INTERNAL_LLVM_LIBRARY=OFF"
   ];
 
+
+  CC = "clang-15";
+  CXX = "clang++-15";
+
   postInstall = ''
     rm -rf $out/share/clickhouse-test
 
