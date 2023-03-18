From: "Edward Langley" <el-github@elangley.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: modify cmake files to fix build errors on darwin
Date: Sat, 18 Mar 2023 17:55:22 +0000
Message-ID: <221882.patch.660720ba72dd@nixpkgs.nixlore.dev>
In-Reply-To: <221882@nixpkgs.nixlore.dev>
References: <221882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221882/commits/660720ba72ddf6b88623567815a031a264b28bfb
X-GitHub-Login: fiddlerwoaroof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/clickhouse/default.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index b3a1754dcab6..b7ccdd9c6464 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, cmake, libtool, llvm-bintools, ninja
-, boost, brotli, capnproto, cctz, clang-unwrapped, double-conversion
+, boost, brotli, capnproto, cctz, clang-unwrapped, double-conversion, findutils
 , icu, jemalloc, libcpuid, libxml2, lld, llvm, lz4, libmysqlclient, openssl, perl
 , poco, protobuf, python3, rapidjson, re2, rdkafka, readline, sparsehash, unixODBC
-, xxHash, zstd
+, xxHash, zstd, darwin
 , nixosTests
 }:
 
@@ -20,13 +20,25 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ZFS7RgeTV/eMSiI0o9WO1fHjRkPDNZs0Gm3w+blGsz0=";
   };
 
-  nativeBuildInputs = [ cmake libtool llvm-bintools ninja ];
   buildInputs = [
     boost brotli capnproto cctz clang-unwrapped double-conversion
     icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
     poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
     xxHash zstd
-  ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
+  ]
+  ++ lib.optional stdenv.hostPlatform.isx86 libcpuid
+  ++ lib.optional stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+    darwin.apple_sdk.frameworks.ApplicationServices
+  ];
+  nativeBuildInputs =
+    [cmake darwin.cctools llvm-bintools ninja findutils]
+    ++ lib.optional stdenv.isDarwin darwin.bootstrap_cmds;
+
+  prePatch = ''
+    sed -i 's|gfind|find|' cmake/tools.cmake
+    sed -i 's|ggrep|grep|' cmake/tools.cmake
+  '';
 
   postPatch = ''
     patchShebangs src/
@@ -71,6 +83,6 @@ stdenv.mkDerivation rec {
     description = "Column-oriented database management system";
     license = licenses.asl20;
     maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
+    platforms = [platforms.linux platforms.darwin];
   };
 }
