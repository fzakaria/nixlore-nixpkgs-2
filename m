From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] matrix-synapse: use ensure user and database options
Date: Mon, 28 Nov 2022 16:43:53 +0000
Message-ID: <203474.patch.18f3e9dcf92c@nixpkgs.nixlore.dev>
In-Reply-To: <203474@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474/commits/18f3e9dcf92caf3f078ce70e6b0743f147675564
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the explicit database setup script to instead use the
PostgreSQL `ensureUsers` and `ensureDatabases` options.
---
 nixos/tests/matrix/synapse.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
index 698d67c793e3..9803ec997e90 100644
--- a/nixos/tests/matrix/synapse.nix
+++ b/nixos/tests/matrix/synapse.nix
@@ -98,13 +98,22 @@ in {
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
 
       networking.extraHosts = ''
