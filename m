From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vector: 0.10.0 -> 0.11.0
Date: Fri, 25 Dec 2020 03:23:12 +0000
Message-ID: <107557.patch.b89fab97b677@nixpkgs.nixlore.dev>
In-Reply-To: <107557@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557/commits/b89fab97b677c112f6566807ab4875edafff748e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 69 +++++++++++++++++-------------
 1 file changed, 40 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index d7b141153f46..42d895c5ed74 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -1,42 +1,53 @@
-{ stdenv, lib, fetchFromGitHub, rustPlatform
-, openssl, pkg-config, protobuf
-, Security, libiconv, rdkafka
-, tzdata
+{ stdenv, lib, fetchFromGitHub, rustPlatform, openssl, pkg-config, protobuf
+, Security, libiconv, rdkafka, tzdata
 
-, features ?
-    ((if stdenv.isAarch64
-     then [ "jemallocator" "rdkafka" "rdkafka/dynamic_linking" ]
-     else [ "leveldb" "leveldb/leveldb-sys-2" "jemallocator" "rdkafka" "rdkafka/dynamic_linking" ])
-     ++
-     (lib.optional stdenv.targetPlatform.isUnix "unix")
-     ++
-     [ "sinks" "sources" "transforms" ])
-, coreutils
-, CoreServices
-}:
+, features ? ((if stdenv.isAarch64 then [
+  "jemallocator"
+  "rdkafka"
+  "rdkafka/dynamic_linking"
+] else [
+  "leveldb"
+  "leveldb/leveldb-sys-2"
+  "jemallocator"
+  "rdkafka"
+  "rdkafka/dynamic_linking"
+]) ++ (lib.optional stdenv.targetPlatform.isUnix "unix")
+  ++ [ "sinks" "sources" "transforms" ]), coreutils, CoreServices }:
 
 rustPlatform.buildRustPackage rec {
   pname = "vector";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
-    owner  = "timberio";
-    repo   = pname;
-    rev    = "v${version}";
-    sha256 = "0q6x3fvwwh18iyznqlr09n3zppzgw9jaz973s8haz54hnxj16wx0";
+    owner = "timberio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xyk/6WYCzD1IM/jgt+6VT2GTNClE8qdUSEXWQlpY/Bg=";
   };
 
-  cargoSha256 = "Y/vDYXWQ65zZ86vTwP4aCZYCMZuqbz6tpfv4uRkFAzc=";
+  cargoSha256 = "";
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl protobuf rdkafka ]
-                ++ stdenv.lib.optional stdenv.isDarwin [ Security libiconv coreutils CoreServices ];
+    ++ stdenv.lib.optional stdenv.isDarwin [
+      Security
+      libiconv
+      coreutils
+      CoreServices
+    ];
 
   # needed for internal protobuf c wrapper library
-  PROTOC="${protobuf}/bin/protoc";
-  PROTOC_INCLUDE="${protobuf}/include";
+  PROTOC = "${protobuf}/bin/protoc";
+  PROTOC_INCLUDE = "${protobuf}/include";
 
-  cargoBuildFlags = [ "--no-default-features" "--features" "${lib.concatStringsSep "," features}" ];
-  checkPhase = "TZDIR=${tzdata}/share/zoneinfo cargo test --no-default-features --features ${lib.concatStringsSep "," features} -- --test-threads 1";
+  cargoBuildFlags = [
+    "--no-default-features"
+    "--features"
+    "${lib.concatStringsSep "," features}"
+  ];
+  checkPhase =
+    "TZDIR=${tzdata}/share/zoneinfo cargo test --no-default-features --features ${
+      lib.concatStringsSep "," features
+    } -- --test-threads 1";
 
   # recent overhauls of DNS support in 0.9 mean that we try to resolve
   # vector.dev during the checkPhase, which obviously isn't going to work.
@@ -54,14 +65,14 @@ rustPlatform.buildRustPackage rec {
       --replace "#[test]" ""
 
     ${lib.optionalString (!builtins.elem "transforms-geoip" features) ''
-        substituteInPlace ./Cargo.toml --replace '"transforms-geoip",' ""
+      substituteInPlace ./Cargo.toml --replace '"transforms-geoip",' ""
     ''}
   '';
 
   meta = with stdenv.lib; {
     description = "A high-performance logs, metrics, and events router";
-    homepage    = "https://github.com/timberio/vector";
-    license     = with licenses; [ asl20 ];
+    homepage = "https://github.com/timberio/vector";
+    license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ thoughtpolice happysalada ];
   };
 }
