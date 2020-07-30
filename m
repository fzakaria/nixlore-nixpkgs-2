From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postgres Add syslog option
Date: Thu, 30 Jul 2020 13:15:23 +0000
Message-ID: <94231.patch.050cdf81befb@nixpkgs.nixlore.dev>
In-Reply-To: <94231@nixpkgs.nixlore.dev>
References: <94231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94231/commits/050cdf81befb6479c01678fe2274c5aed1e3129f
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the option to use postgres to log all your queries should
be quite valuable to many users.

Doing this at application level is usually less reliable and slower.
---
 .../modules/services/databases/postgresql.nix | 24 +++++++++++++++++--
 nixos/tests/postgresql.nix                    |  1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 579b6a4d9c67..2bbd5ed51bf5 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -16,12 +16,24 @@ let
     ''
       hba_file = '${pkgs.writeText "pg_hba.conf" cfg.authentication}'
       ident_file = '${pkgs.writeText "pg_ident.conf" cfg.identMap}'
-      log_destination = 'stderr'
       log_line_prefix = '${cfg.logLinePrefix}'
       listen_addresses = '${if cfg.enableTCPIP then "*" else "localhost"}'
       port = ${toString cfg.port}
+      ${if cfg.enableSystemLogging then logSys else logStdErr}
       ${cfg.extraConfig}
-    ''; 
+    '';
+
+  logStdErr = ''
+      log_destination = 'stderr'
+  '';
+
+  logSys = ''
+        log_connections = yes
+        log_statement = 'all'
+        logging_collector = yes
+        log_disconnections = yes
+        log_destination = 'syslog'
+  '';
 
   groupAccessAvailable = versionAtLeast postgresql.version "11.0";
 
@@ -177,6 +189,14 @@ in
         '';
       };
 
+      enableSystemLogging = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+            Will enable system logging and log all queries.
+            journalctl -fu postgresql.service
+        '';
+      };
       enableTCPIP = mkOption {
         type = types.bool;
         default = false;
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index 3201e22555ea..5b9cc1a6dfaa 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -32,6 +32,7 @@ let
         services.postgresql = {
           enable = true;
           package = postgresql-package;
+          enableSystemLogging = true; # makes sense for the test I suppose
         };
 
         services.postgresqlBackup = {
