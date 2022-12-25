From: "Shiva Kaul" <shiva.kaul@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/postgresql: add option for domain sockets
Date: Sun, 25 Dec 2022 21:08:14 +0000
Message-ID: <207736.patch.3cbd645532eb@nixpkgs.nixlore.dev>
In-Reply-To: <207736@nixpkgs.nixlore.dev>
References: <207736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207736/commits/3cbd645532eb7245694c6d6553ccfa43c126ee86
X-GitHub-Login: shivak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `socketDir` option corresponding to PostgreSQL's `unix_socket_directories` setting, and uses it in the setup scripts run post-start.
---
 nixos/modules/services/databases/postgresql.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 6665e7a088fc..57632b0cc48b 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -58,6 +58,15 @@ in
         '';
       };
 
+      socketDir = mkOption { 
+        type = with types; nullOr path;
+        default = /run/postgresql;
+        description = lib.mdDoc ''
+          Directory where PostgreSQL opens a UNIX domain socket to which clients can connect. 
+          A null value opens no socket, leaving PostgreSQL accessible only via TCP/IP.
+        '';
+      };
+
       checkConfig = mkOption {
         type = types.bool;
         default = true;
@@ -435,6 +444,7 @@ in
         log_line_prefix = cfg.logLinePrefix;
         listen_addresses = if cfg.enableTCPIP then "*" else "localhost";
         port = cfg.port;
+        unix_socket_directories = toString cfg.socketDir;
       };
 
     services.postgresql.package = let
@@ -509,9 +519,10 @@ in
           '';
 
         # Wait for PostgreSQL to be ready to accept connections.
-        postStart =
-          ''
-            PSQL="psql --port=${toString cfg.port}"
+        postStart = let  
+          connection = if (cfg.socketDir == null) then "--port=${toString cfg.port}" else "--host=${toString cfg.socketDir}";
+          in ''
+            PSQL="psql ${connection}"
 
             while ! $PSQL -d postgres -c "" 2> /dev/null; do
                 if ! kill -0 "$MAINPID"; then exit 1; fi
