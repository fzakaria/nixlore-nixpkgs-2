From: "Kaz Wesley" <keziahw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] (squashme) more specific platform test
Date: Fri, 08 Oct 2021 19:18:36 +0000
Message-ID: <141009.patch.454f2ec2f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <141009@nixpkgs.nixlore.dev>
References: <141009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141009/commits/454f2ec2f0ec4780da0aa17bee08d80beb0ba528
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/servers/clickhouse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index a4e8f5b88004..28a6536cfaed 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
     poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
     xxHash zstd
-  ] ++ lib.optional stdenv.isx86_64 libcpuid;
+  ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
 
   postPatch = ''
     patchShebangs src/
