From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Suggestion for attribute set
Date: Thu, 30 Jul 2020 13:15:24 +0000
Message-ID: <94231.patch.9ec49ee4a29b@nixpkgs.nixlore.dev>
In-Reply-To: <94231@nixpkgs.nixlore.dev>
References: <94231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94231/commits/9ec49ee4a29b79c19169797deb098e98651e3cd6
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 73 ++++++++++++++-----
 nixos/tests/postgresql.nix                    |  8 +-
 2 files changed, 62 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 2bbd5ed51bf5..345ef3439d0e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -19,22 +19,15 @@ let
       log_line_prefix = '${cfg.logLinePrefix}'
       listen_addresses = '${if cfg.enableTCPIP then "*" else "localhost"}'
       port = ${toString cfg.port}
-      ${if cfg.enableSystemLogging then logSys else logStdErr}
+      log_connections = ${pgBool cfg.log.connections}
+      log_statement = '${cfg.log.statement}'
+      logging_collector = ${pgBool cfg.log.collector}
+      log_disconnections = ${pgBool cfg.log.disconnections}
+      log_destination = '${builtins.concatStringsSep "," cfg.log.destination}'
       ${cfg.extraConfig}
     '';
 
-  logStdErr = ''
-      log_destination = 'stderr'
-  '';
-
-  logSys = ''
-        log_connections = yes
-        log_statement = 'all'
-        logging_collector = yes
-        log_disconnections = yes
-        log_destination = 'syslog'
-  '';
-
+  pgBool = option: if option then "yes" else "no";
   groupAccessAvailable = versionAtLeast postgresql.version "11.0";
 
 in
@@ -189,12 +182,56 @@ in
         '';
       };
 
-      enableSystemLogging = mkOption {
-        type = types.bool;
-        default = false;
+      log = mkOption {
+        type = types.submodule {
+          options = {
+            connections = mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                     connections attempts made to the server.
+                '';
+            };
+            disconnections = mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                     session terminations.
+                '';
+            };
+            statement = mkOption {
+                type = types.enum [ "none" "dll" "mod" "all" ];
+                default = "none";
+                description = ''
+                    Controls which SQL statements are ged.
+                '';
+            };
+            collector = mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                   Enable the ging collector which is more robust
+                   then sys but uses files.
+                   ging collector will capture linking failure
+                   messages for example, and will never drop a message
+                   (at risk of freezing the system).
+                '';
+            };
+            destination = mkOption {
+                type = types.listOf(types.enum["stderr" "csvlog" "syslog" "eventlog"]);
+                default = ["stderr"];
+                description = ''
+                     where to send the log.
+                     csvlog needs to have the logging collector enabled.
+                     eventlog is for windows only (it's unlikely you run that).
+                '';
+            };
+          };
+        };
+        default = {};
         description = ''
-            Will enable system logging and log all queries.
-            journalctl -fu postgresql.service
+           Specify how to do logging.
+           For more info see: https://www.postgresql.org/docs/9.5/runtime-config-logging.html
         '';
       };
       enableTCPIP = mkOption {
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index 5b9cc1a6dfaa..899b858e702c 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -32,7 +32,13 @@ let
         services.postgresql = {
           enable = true;
           package = postgresql-package;
-          enableSystemLogging = true; # makes sense for the test I suppose
+          log = {
+            connections = true;
+            disconnections = true;
+            statement = "all";
+            collector = true;
+            destination = ["syslog"];
+          };
         };
 
         services.postgresqlBackup = {
