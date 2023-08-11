From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] arangodb: stdenvGcc10->stdenv since gcc 11+ is suggested
Date: Fri, 11 Aug 2023 18:32:02 +0000
Message-ID: <248568.patch.62ed0369a71d@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/62ed0369a71d8149b093ba4c5cc755b2eea78c74
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index b4c5cda19594..e4b67f51fe54 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,4 +1,4 @@
-{ gcc10Stdenv
+{ stdenv
 , git
 , lib
 , fetchFromGitHub
@@ -12,9 +12,7 @@
 , which
 }:
 
-# Arango 3.10.0 officially only supports gcc11+, but seems to compile
-# with 10
-gcc10Stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "arangodb";
   version = "3.10.0";
 
@@ -48,8 +46,8 @@ gcc10Stdenv.mkDerivation rec {
     "-DUSE_MAINTAINER_MODE=OFF"
 
     # avoid using builder's /proc/cpuinfo
-    "-DHAVE_SSE42=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
-    "-DASM_OPTIMIZATIONS=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
+    "-DHAVE_SSE42=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
+    "-DASM_OPTIMIZATIONS=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
   ];
 
   meta = with lib; {
