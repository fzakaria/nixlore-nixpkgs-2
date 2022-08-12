From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fastddsgen: switch to openjdk11
Date: Fri, 12 Aug 2022 19:39:06 +0000
Message-ID: <186326.patch.1c84dfc1d3c2@nixpkgs.nixlore.dev>
In-Reply-To: <186326@nixpkgs.nixlore.dev>
References: <186326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186326/commits/1c84dfc1d3c2cd470f3142133bcb1da5a48b9dce
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation still talks about openjdk-8-jdk
(https://fast-dds.docs.eprosima.com/en/latest/installation/sources/sources_linux.html#java-sl),
but their CI uses openjdk-11-jdk
(https://github.com/eProsima/Fast-DDS-Gen/blob/25080a317dde64aee07f44f1dbe869960c8c2c81/.github/actions/install-apt-packages/action.yml).
---
 pkgs/development/tools/fastddsgen/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
index a70c0244535a..611b6c9933f4 100644
--- a/pkgs/development/tools/fastddsgen/default.nix
+++ b/pkgs/development/tools/fastddsgen/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, runtimeShell, writeText, fetchFromGitHub, gradle, openjdk8, git, perl, cmake }:
+{ lib, stdenv, runtimeShell, writeText, fetchFromGitHub, gradle, openjdk11, git, perl, cmake }:
 let
   pname = "fastddsgen";
   version = "2.2.0";
@@ -15,7 +15,7 @@ let
   deps = stdenv.mkDerivation {
     pname = "${pname}-deps";
     inherit src version;
-    nativeBuildInputs = [ gradle openjdk8 perl ];
+    nativeBuildInputs = [ gradle openjdk11 perl ];
 
     buildPhase = ''
       export GRADLE_USER_HOME=$(mktemp -d);
@@ -39,7 +39,7 @@ in
 stdenv.mkDerivation {
   inherit pname src version;
 
-  nativeBuildInputs = [ gradle openjdk8 ];
+  nativeBuildInputs = [ gradle openjdk11 ];
 
   # use our offline deps
   postPatch = ''
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     # Override the default start script to use absolute java path
     cat  <<EOF >$out/bin/fastddsgen
     #!${runtimeShell}
-    exec ${openjdk8}/bin/java -jar "$out/share/fastddsgen/java/fastddsgen.jar" "\$@"
+    exec ${openjdk11}/bin/java -jar "$out/share/fastddsgen/java/fastddsgen.jar" "\$@"
     EOF
     chmod a+x "$out/bin/fastddsgen"
 
@@ -92,6 +92,6 @@ stdenv.mkDerivation {
       used to publish or subscribe.
     '';
     maintainers = with maintainers; [ wentasah ];
-    platforms = openjdk8.meta.platforms;
+    platforms = openjdk11.meta.platforms;
   };
 }
