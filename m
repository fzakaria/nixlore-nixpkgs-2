From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] neo4j: add nixosTest to passthru
Date: Tue, 31 Aug 2021 15:06:22 +0000
Message-ID: <136300.patch.f70f6bc9763c@nixpkgs.nixlore.dev>
In-Reply-To: <136300@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300/commits/f70f6bc9763c448ddb9c78ba429a80457fc30649
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/neo4j/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index f6ffb74a12db..aedd958aa482 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, openjdk11, which, gawk }:
+{ stdenv, lib, fetchurl, nixosTests, makeWrapper, openjdk11, which, gawk }:
 
 stdenv.mkDerivation rec {
   pname = "neo4j";
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     $out/bin/neo4j-admin set-initial-password neo4j
   '';
 
+  passthru.tests.nixos = nixosTests.neo4j;
+
   meta = with lib; {
     description = "A highly scalable, robust (fully ACID) native graph database";
     homepage = "http://www.neo4j.org/";
