From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplify conditional around aarch64
Date: Fri, 25 Dec 2020 03:23:13 +0000
Message-ID: <107557.patch.d7b89aee46b0@nixpkgs.nixlore.dev>
In-Reply-To: <107557@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557/commits/d7b89aee46b0add99e609b33a9dccada97a02685
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 42d895c5ed74..9f4a9275f0b3 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -1,18 +1,11 @@
 { stdenv, lib, fetchFromGitHub, rustPlatform, openssl, pkg-config, protobuf
 , Security, libiconv, rdkafka, tzdata
 
-, features ? ((if stdenv.isAarch64 then [
-  "jemallocator"
-  "rdkafka"
-  "rdkafka/dynamic_linking"
-] else [
-  "leveldb"
-  "leveldb/leveldb-sys-2"
-  "jemallocator"
-  "rdkafka"
-  "rdkafka/dynamic_linking"
-]) ++ (lib.optional stdenv.targetPlatform.isUnix "unix")
-  ++ [ "sinks" "sources" "transforms" ]), coreutils, CoreServices }:
+, features ?
+  ((lib.optional (!stdenv.isAarch64) [ "leveldb" "leveldb/leveldb-sys-2" ]
+    ++ [ "jemallocator" "rdkafka" "rdkafka/dynamic_linking" ])
+    ++ (lib.optional stdenv.targetPlatform.isUnix "unix")
+    ++ [ "sinks" "sources" "transforms" ]), coreutils, CoreServices }:
 
 rustPlatform.buildRustPackage rec {
   pname = "vector";
