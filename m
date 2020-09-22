From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neo4j: add nixosTest to passthru
Date: Tue, 22 Sep 2020 05:58:16 +0000
Message-ID: <98443.patch.2b97558c1f37@nixpkgs.nixlore.dev>
In-Reply-To: <98443@nixpkgs.nixlore.dev>
References: <98443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98443/commits/2b97558c1f376b013b17ee1928bc28e30ac85091
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/neo4j/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index 78999ed12214..5ce05522070f 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -1,6 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, openjdk11, which, gawk }:
-
-with stdenv.lib;
+{ stdenv, fetchurl, nixosTests, makeWrapper, openjdk11, which, gawk }:
 
 stdenv.mkDerivation rec {
   pname = "neo4j";
@@ -32,6 +30,8 @@ stdenv.mkDerivation rec {
     $out/bin/neo4j-admin set-initial-password neo4j
   '';
 
+  passthru.tests.nixos = nixosTests.neo4j;
+
   meta = with stdenv.lib; {
     description = "A highly scalable, robust (fully ACID) native graph database";
     homepage = "http://www.neo4j.org/";
