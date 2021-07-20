From: "David R Connell" <davidconnell12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neo4j: bump to version 4.3.2
Date: Tue, 20 Jul 2021 20:05:44 +0000
Message-ID: <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857/commits/13522b74b200064b7cb0e8487a33ac2a35e8388a
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Neo4j discontinued neo4j-import in version 4.
- Also updates java to 11 as specified by neo4j.
---
 pkgs/servers/nosql/neo4j/default.nix | 10 ++++------
 pkgs/top-level/all-packages.nix      |  2 +-
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index 173d22c0a7d6..33b5245163aa 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -1,14 +1,12 @@
 { lib, stdenv, fetchurl, makeWrapper, jre, which, gawk, bashInteractive }:
 
-with lib;
-
 stdenv.mkDerivation rec {
   pname = "neo4j";
-  version = "3.5.14";
+  version = "4.3.2";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${version}-unix.tar.gz";
-    sha256 = "1zjb6cgk2lpzx6pq1cs5fh65in6b5ccpl1cgfiglgpjc948mnhzv";
+    sha256 = "3474f3ec9da57fb627af71652ae6ecbd036e6ea689379f09e77e4cd8ba4b5515";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -27,7 +25,7 @@ stdenv.mkDerivation rec {
     _EOF_
     chmod +x $compgen_wrapper
 
-    for NEO4J_SCRIPT in neo4j neo4j-admin neo4j-import cypher-shell
+    for NEO4J_SCRIPT in neo4j neo4j-admin cypher-shell
     do
         makeWrapper "$out/share/neo4j/bin/$NEO4J_SCRIPT" \
             "$out/bin/$NEO4J_SCRIPT" \
@@ -40,7 +38,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A highly scalable, robust (fully ACID) native graph database";
-    homepage = "http://www.neo4j.org/";
+    homepage = "https://www.neo4j.org/";
     license = licenses.gpl3Only;
 
     maintainers = [ maintainers.offline ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df8cf1d91f3a..f3f4681cc9e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20003,7 +20003,7 @@ in
   check_systemd = callPackage ../servers/monitoring/nagios/plugins/check_systemd.nix { };
 
   neo4j = callPackage ../servers/nosql/neo4j {
-    jre = jre8_headless;
+    jre = openjdk11_headless;
   };
 
   neo4j-desktop = callPackage ../applications/misc/neo4j-desktop { };
