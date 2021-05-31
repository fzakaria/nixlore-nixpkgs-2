From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_partman: add patch for CVE-2021-33204
Date: Mon, 31 May 2021 13:22:07 +0000
Message-ID: <125088.patch.d9b8852de59e@nixpkgs.nixlore.dev>
In-Reply-To: <125088@nixpkgs.nixlore.dev>
References: <125088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125088/commits/d9b8852de59eff0d50aaade2407997a2884789d4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream squashes entire releases. joy. fetchpatch to the rescue.
---
 pkgs/servers/sql/postgresql/ext/pg_partman.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
index 9a289919558c..61b78fbca834 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, postgresql }:
+{ stdenv, fetchFromGitHub, fetchpatch, postgresql }:
 
 stdenv.mkDerivation rec {
   pname = "pg_partman";
@@ -13,6 +13,18 @@ stdenv.mkDerivation rec {
     sha256 = "0wr2nivp0b8vk355rnv4bygiashq98q9zhfgdbxzhm7bgxd01rk2";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-33204.patch";
+      url = "https://github.com/pgpartman/pg_partman/commit/0b6565ad378c358f8a6cd1d48ddc482eb7f854d3.patch";
+      includes = [
+        "sql/functions/check_name_length.sql"
+        "sql/tables/tables.sql"
+      ];
+      sha256 = "002zbbabianagqpck4kdnj0db1pq5v69v08q7kd5vnks2qy31c8f";
+    })
+  ];
+
   installPhase = ''
     mkdir -p $out/{lib,share/postgresql/extension}
 
