From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixos/matrix-synapse: use ensure user and database options
Date: Mon, 18 Sep 2023 20:04:42 +0000
Message-ID: <255961.patch.4e10fda5e869@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/4e10fda5e869a667d3a4a9ca7555c075ff123344
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the explicit database setup script to instead use the
PostgreSQL `ensureUsers` and `ensureDatabases` options.
---
 nixos/tests/matrix/synapse.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
index 98b077469192..0a692be72a39 100644
--- a/nixos/tests/matrix/synapse.nix
+++ b/nixos/tests/matrix/synapse.nix
@@ -103,13 +103,22 @@ in {
         #   - services.matrix-synapse.database_user
         #
         # The values used here represent the default values of the module.
-        initialScript = pkgs.writeText "synapse-init.sql" ''
-          CREATE ROLE "matrix-synapse" WITH LOGIN PASSWORD 'synapse';
-          CREATE DATABASE "matrix-synapse" WITH OWNER "matrix-synapse"
-            TEMPLATE template0
-            LC_COLLATE = "C"
-            LC_CTYPE = "C";
-        '';
+        ensureUsers = [
+          {
+            name = "matrix-synapse";
+            passwordFile = builtins.toFile "pwd" "synapse";
+          }
+        ];
+
+        ensureDatabases = [
+          {
+            name = "matrix-synapse";
+            owner = "matrix-synapse";
+            template = "template0";
+            lcCollate = "C";
+            lcCtype = "C";
+          }
+        ];
       };
 
       services.redis.servers.matrix-synapse = {
