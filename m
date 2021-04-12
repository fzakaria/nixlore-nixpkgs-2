From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Migrate database options
Date: Mon, 12 Apr 2021 20:34:51 +0000
Message-ID: <119262.patch.162e371eab1a@nixpkgs.nixlore.dev>
In-Reply-To: <119262@nixpkgs.nixlore.dev>
References: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262/commits/162e371eab1ace1a1318e80e36c7e90c1da0ea01
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 61 +++++++++-----------
 1 file changed, 27 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index ac1213a04681..63708a9e00a5 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -95,6 +95,30 @@ in {
             description = "Use Unix socket";
           };
         };
+
+        options.database = {
+          hostname = lib.mkOption {
+            type = lib.types.str;
+            default = if cfg.database.createLocally then "/run/postgresql" else null;
+            example = "192.168.15.47";
+            description = "Database host address or unix socket";
+          };
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 5432;
+            description = "Database host port";
+          };
+          name = lib.mkOption {
+            type = lib.types.str;
+            default = "peertube";
+            description = "Database name";
+          };
+          username = lib.mkOption {
+            type = lib.types.str;
+            default = "peertube";
+            description = "Database user";
+          };
+        };
       };
       default = {};
       description = ''
@@ -135,31 +159,6 @@ in {
         description = "Configure local PostgreSQL database server for PeerTube";
       };
 
-      host = lib.mkOption {
-        type = lib.types.str;
-        default = if cfg.database.createLocally then "/run/postgresql" else null;
-        example = "192.168.15.47";
-        description = "Database host address or unix socket";
-      };
-
-      port = lib.mkOption {
-        type = lib.types.int;
-        default = 5432;
-        description = "Database host port";
-      };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "peertube";
-        description = "Database name";
-      };
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "peertube";
-        description = "Database user";
-      };
-
       passwordFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
@@ -219,12 +218,6 @@ in {
     ];
 
     services.peertube.settings = {
-      database = {
-        hostname = cfg.database.host;
-        port = cfg.database.port;
-        name = cfg.database.name;
-        username = cfg.database.user;
-      };
       storage = {
         tmp = "/var/lib/peertube/storage/tmp/";
         avatars = "/var/lib/peertube/storage/avatars/";
@@ -256,9 +249,9 @@ in {
 
       script = let
         psqlSetupCommands = pkgs.writeText "peertube-init.sql" ''
-          SELECT 'CREATE USER "${cfg.database.user}"' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = '${cfg.database.user}')\gexec
-          SELECT 'CREATE DATABASE "${cfg.database.name}" OWNER "${cfg.database.user}" TEMPLATE template0 ENCODING UTF8' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '${cfg.database.name}')\gexec
-          \c '${cfg.database.name}'
+          SELECT 'CREATE USER "${cfg.settings.database.username}"' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = '${cfg.settings.database.username}')\gexec
+          SELECT 'CREATE DATABASE "${cfg.settings.database.name}" OWNER "${cfg.settings.database.username}" TEMPLATE template0 ENCODING UTF8' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '${cfg.settings.database.name}')\gexec
+          \c '${cfg.settings.database.name}'
           CREATE EXTENSION IF NOT EXISTS pg_trgm;
           CREATE EXTENSION IF NOT EXISTS unaccent;
         '';
