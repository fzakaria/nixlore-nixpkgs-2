From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squirrel-sql: use supported JRE
Date: Tue, 30 May 2023 15:00:09 +0000
Message-ID: <235015.patch.f5bcaaf72806@nixpkgs.nixlore.dev>
In-Reply-To: <235015@nixpkgs.nixlore.dev>
References: <235015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235015/commits/f5bcaaf7280610ef96f51f63f473caa841e9ada0
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of squirrel doesn't support the current default JRE
in nixpkgs (19). Since this is a property of squirrel-sql, changed it
in squirrel-sql's `default.nix`.
---
 pkgs/development/tools/database/squirrel-sql/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index 1a931b2b10c3..e41fcedf3dbe 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -1,9 +1,13 @@
 # To enable specific database drivers, override this derivation and pass the
 # driver packages in the drivers argument (e.g. mysql_jdbc, postgresql_jdbc).
 { lib, stdenv, fetchurl, makeDesktopItem, makeWrapper, unzip
-, jre
+# Squirrel SQL 4.5.1 supports JRE's through version 17
+, jdk17
 , drivers ? []
 }:
+let
+  jre = jdk17;
+in
 stdenv.mkDerivation rec {
   pname = "squirrel-sql";
   version = "4.5.1";
