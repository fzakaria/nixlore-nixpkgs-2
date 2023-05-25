From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timescaledb_toolkit: mark broken on darwin
Date: Thu, 25 May 2023 22:28:27 +0000
Message-ID: <234087.patch.3cb950e2f3d4@nixpkgs.nixlore.dev>
In-Reply-To: <234087@nixpkgs.nixlore.dev>
References: <234087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234087/commits/3cb950e2f3d4a0ae2a35063f346b43a055b4f04b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
index 4ac40bad7fd4..2a0f3de88499 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
@@ -5,6 +5,7 @@
 , nixosTests
 , cargo-pgx_0_7_1
 , nix-update-script
+, stdenv
 }:
 
 (buildPgxExtension.override {cargo-pgx = cargo-pgx_0_7_1;})rec {
@@ -41,6 +42,6 @@
     license = licenses.asl20;
 
     # as it needs to be used with timescaledb, simply use the condition from there
-    broken = versionOlder postgresql.version "12";
+    broken = versionOlder postgresql.version "12" || stdenv.isDarwin;
   };
 }
