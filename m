From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickhouse: fix non-x86 build
Date: Fri, 08 Oct 2021 19:18:35 +0000
Message-ID: <141009.patch.3ea7e4cd365c@nixpkgs.nixlore.dev>
In-Reply-To: <141009@nixpkgs.nixlore.dev>
References: <141009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141009/commits/3ea7e4cd365ca7ae79e813fc3165bbbf4c093cd0
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcpuid is only needed, and only available, on x86.
---
 pkgs/servers/clickhouse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index ce514ea31c03..a4e8f5b88004 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -22,10 +22,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake libtool llvm-bintools ninja ];
   buildInputs = [
     boost brotli capnproto cctz clang-unwrapped double-conversion
-    icu jemalloc libcpuid libxml2 lld llvm lz4 libmysqlclient openssl perl
+    icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
     poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
     xxHash zstd
-  ];
+  ] ++ lib.optional stdenv.isx86_64 libcpuid;
 
   postPatch = ''
     patchShebangs src/
