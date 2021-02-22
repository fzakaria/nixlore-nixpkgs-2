From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] ammonite: scalac is a build tool (like zip), so take it from buildPackages
Date: Mon, 22 Feb 2021 01:08:22 +0000
Message-ID: <113967.patch.1ffb5a80b2e8@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/1ffb5a80b2e8503ea3e49c8a15acf4b949d47a7f
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index d46818e8564c..6b0e39c4ba94 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPackages, zip, fetchFromGitHub, writeText, writeScript, fetchurl, ncurses, coreutils, bash, scala_2_12, scala_2_13, jre, gnused, disableRemoteLogging ? true }:
+{ lib, stdenv, buildPackages, zip, fetchFromGitHub, writeText, writeScript, fetchurl, ncurses, coreutils, bash, jre, gnused, disableRemoteLogging ? true }:
 
 let
   # fetchurl enriched with artifact info in passthru parsed out of the url
@@ -108,7 +108,7 @@ let
     };
 in {
   ammonite_2_12 = common {
-    scala = scala_2_12.override{ inherit jre; };
+    scala = buildPackages.scala_2_12.override{ inherit jre; };
 /*
 produced with
 
@@ -187,7 +187,7 @@ sha1sum $(coursier fetch --scala-version $SCALAVERSION $DEPS) | \
   };
 
   ammonite_2_13 = common {
-    scala = scala_2_13.override{ inherit jre; };
+    scala = buildPackages.scala_2_13.override{ inherit jre; };
 /*
 produced with
 
