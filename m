From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-synapse: Add worker instancing options
Date: Fri, 07 Jul 2023 08:47:23 +0000
Message-ID: <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
In-Reply-To: <242026@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026/commits/ca8f54487f6d07cf84022738740259dc4b93b7a0
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly adapted from https://github.com/Dali99/nixos-matrix-modules

Co-authored-by: h7x4 <h7x4@nani.wtf>
Co-authored-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 nixos/modules/module-list.nix                 |   2 +-
 .../services/matrix/synapse/default.nix       |  81 ++++++--
 .../services/matrix/synapse/synapse.md        |  25 +++
 .../services/matrix/synapse/workers.nix       | 182 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/matrix/synapse-workers.nix        |  45 +++++
 6 files changed, 314 insertions(+), 22 deletions(-)
 create mode 100644 nixos/modules/services/matrix/synapse/workers.nix
 create mode 100644 nixos/tests/matrix/synapse-workers.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 534ba51b1403..a48faa7cdf3f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -597,7 +597,7 @@
   ./services/matrix/mjolnir.nix
   ./services/matrix/mx-puppet-discord.nix
   ./services/matrix/pantalaimon.nix
-  ./services/matrix/synapse/default.nix
+  ./services/matrix/synapse
   ./services/misc/airsonic.nix
   ./services/misc/ananicy.nix
   ./services/misc/ankisyncd.nix
diff --git a/nixos/modules/services/matrix/synapse/default.nix b/nixos/modules/services/matrix/synapse/default.nix
index 3dca3ff94f21..14e65b565dfe 100644
--- a/nixos/modules/services/matrix/synapse/default.nix
+++ b/nixos/modules/services/matrix/synapse/default.nix
@@ -8,7 +8,7 @@ let
 
   # remove null values from the final configuration
   finalSettings = lib.filterAttrsRecursive (_: v: v != null) cfg.settings;
-  configFile = format.generate "homeserver.yaml" finalSettings;
+  commonConfigFile = format.generate "homeserver.yaml" finalSettings;
   logConfigFile = format.generate "log_config.yaml" cfg.logConfig;
 
   pluginsEnv = cfg.package.python.buildEnv.override {
@@ -42,7 +42,7 @@ let
     pkgs.writeShellScriptBin "matrix-synapse-register_new_matrix_user" ''
       exec ${cfg.package}/bin/register_new_matrix_user \
         $@ \
-        ${lib.concatMapStringsSep " " (x: "-c ${x}") ([ configFile ] ++ cfg.extraConfigFiles)} \
+        ${lib.concatMapStringsSep " " (x: "-c ${x}") ([ commonConfigFile ] ++ cfg.extraConfigFiles)} \
         "${listenerProtocol}://${
           if (isIpv6 bindAddress) then
             "[${bindAddress}]"
@@ -134,6 +134,7 @@ in {
     (mkRemovedOptionModule [ "services" "matrix-synapse" "macaroon_secret_key" ] "Pass this value via extraConfigFiles instead" )
     (mkRemovedOptionModule [ "services" "matrix-synapse" "registration_shared_secret" ] "Pass this value via extraConfigFiles instead" )
 
+    (import ./workers.nix { inherit commonConfigFile format pluginsEnv; })
   ];
 
   options = {
@@ -446,20 +447,32 @@ in {
                   };
                 };
               });
-              default = [ {
-                port = 8008;
-                bind_addresses = [ "127.0.0.1" ];
-                type = "http";
-                tls = false;
-                x_forwarded = true;
-                resources = [ {
-                  names = [ "client" ];
-                  compress = true;
-                } {
-                  names = [ "federation" ];
-                  compress = false;
-                } ];
-              } ];
+              default = [
+                {
+                  port = 8008;
+                  bind_addresses = [ "127.0.0.1" ];
+                  type = "http";
+                  tls = false;
+                  x_forwarded = true;
+                  resources = [ {
+                    names = [ "client" ];
+                    compress = true;
+                  } {
+                    names = [ "federation" ];
+                    compress = false;
+                  } ];
+                }
+                (mkIf (cfg.workers.instances != { }) {
+                  port = 9093;
+                  bind_addresses = [ "127.0.0.1" ];
+                  tls = false;
+                  resources = [ {
+                      names = [ "replication" ];
+                      compress = false;
+                    }
+                  ];
+                })
+              ];
               description = lib.mdDoc ''
                 List of ports that Synapse should listen on, their purpose and their configuration.
               '';
@@ -608,6 +621,26 @@ in {
               '';
             };
 
+            redis = mkOption {
+              type = types.submodule {
+                freeformType = format.type;
+                options = {
+                  enabled = mkOption {
+                    type = types.bool;
+                    description = lib.mdDoc ''
+                      Whether to enable redis within synapse.
+
+                      This is required for worker support.
+                    '';
+                    default = cfg.workers.instances != { };
+                    defaultText = literalExpression "config.matrix-synapse.workers.instances != { }";
+                  };
+                };
+              };
+              default = { };
+              description = lib.mdDoc "Settings to for synapse to connect to a redis server.";
+            };
+
             turn_uris = mkOption {
               type = types.listOf types.str;
               default = [];
@@ -705,7 +738,7 @@ in {
       }
     ];
 
-    services.matrix-synapse.configFile = configFile;
+    services.matrix-synapse.configFile = commonConfigFile;
 
     users.users.matrix-synapse = {
       group = "matrix-synapse";
@@ -719,13 +752,19 @@ in {
       gid = config.ids.gids.matrix-synapse;
     };
 
-    systemd.services.matrix-synapse = {
-      description = "Synapse Matrix homeserver";
+    systemd.targets.matrix-synapse = {
+      description = "Matrix synapse parent target";
       after = [ "network.target" ] ++ optional hasLocalPostgresDB "postgresql.service";
       wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services.matrix-synapse = {
+      description = "Synapse Matrix homeserver";
+      wantedBy = [ "matrix-synapse.target" ];
+      partOf = [ "matrix-synapse.target" ];
       preStart = ''
         ${cfg.package}/bin/synapse_homeserver \
-          --config-path ${configFile} \
+          --config-path ${commonConfigFile} \
           --keys-directory ${cfg.dataDir} \
           --generate-keys
       '';
@@ -745,7 +784,7 @@ in {
         '')) ];
         ExecStart = ''
           ${cfg.package}/bin/synapse_homeserver \
-            ${ concatMapStringsSep "\n  " (x: "--config-path ${x} \\") ([ configFile ] ++ cfg.extraConfigFiles) }
+            ${ concatMapStringsSep "\n  " (x: "--config-path ${x} \\") ([ commonConfigFile ] ++ cfg.extraConfigFiles) }
             --keys-directory ${cfg.dataDir}
         '';
         ExecReload = "${pkgs.util-linux}/bin/kill -HUP $MAINPID";
diff --git a/nixos/modules/services/matrix/synapse/synapse.md b/nixos/modules/services/matrix/synapse/synapse.md
index cad91ebf58d5..5b0a4022f678 100644
--- a/nixos/modules/services/matrix/synapse/synapse.md
+++ b/nixos/modules/services/matrix/synapse/synapse.md
@@ -113,6 +113,31 @@ in {
 }
 ```
 
+### Workers {#module-services-matrix-synapse-workers}
+
+The synapse module also supports instantiating workers via the `services.matrix-synapse.workers.instances` option.
+This allows spreading synapse's load over multiple cores.
+
+```
+{
+  services.matrix-synapse = {
+    settings = {
+      send_federation = false;
+      federation_senders = [ "federation_sender1" ];
+    };
+    workers.instances = {
+      federation_sender1 = { ... };
+      federation_receiver = { ... };
+    };
+  };
+}
+```
+
+Setting up a worker will require more changes to the main synapse config and
+routing traffic to the right places via your nginx config.
+
+You should consult synapses upstream documentation on workers for how to configure this.
+
 ## Registering Matrix users {#module-services-matrix-register-users}
 
 If you want to run a server with public registration by anybody, you can
diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
new file mode 100644
index 000000000000..0d6a4c63006b
--- /dev/null
+++ b/nixos/modules/services/matrix/synapse/workers.nix
@@ -0,0 +1,182 @@
+{ commonConfigFile
+, pluginsEnv
+, format
+}:
+
+{ config, lib, pkgs, ... }: let
+  format = pkgs.formats.yaml { };
+
+  cfg = config.services.matrix-synapse;
+
+  inherit (lib) mkOption types;
+
+  # checks if given listener configuration has type as a resource
+  isListenerType = type: l: lib.any (r: lib.any (n: n == type) r.names) l.resources;
+  # Get the first listener that includes the given resource from worker
+  firstListenerOfType = type: ls: lib.lists.findFirst (isListenerType type)
+    (throw "No listener with resource: ${type} configured")
+    ls;
+
+  mainReplicationListener = firstListenerOfType "replication" cfg.settings.listeners;
+in {
+  options.services.matrix-synapse.workers = let
+    workerInstanceType = types.submodule ({ config, ... }: {
+      options.settings = mkOption {
+        type = types.submodule {
+          freeformType = format.type;
+
+          options = {
+            worker_app = mkOption {
+              type = types.enum [
+                "synapse.app.generic_worker"
+                "synapse.app.media_repository"
+              ];
+              description = "The type of worker application";
+              default = "synapse.app.generic_worker";
+            };
+            worker_listeners = mkOption {
+              type = types.listOf workerListenerType;
+              default = [ ];
+              description = "Listener config for the worker, similar to the main synapse listener config";
+            };
+          };
+        };
+        default = { };
+        description = "A freeform option of the workers settings, see upstream synapse documentation for options";
+      };
+    });
+
+    workerListenerType = types.submodule {
+      options = {
+        type = mkOption {
+          type = types.enum [ "http" "metrics" ];
+          description = "The type of the listener";
+          default = "http";
+        };
+        port = mkOption {
+          type = types.port;
+          description = "The TCP port to bind to";
+        };
+        bind_addresses = mkOption {
+          type = with types; listOf str;
+          description = "A list of local addresses to listen on";
+          default = [ "127.0.0.1" "::1" ];
+        };
+        tls = mkOption {
+          type = types.bool;
+          description = ''
+            Whether to enable TLS for this listener.
+            Will use the TLS key/cert specified in tls_private_key_path / tls_certificate_path.
+          '';
+          default = false;
+        };
+        x_forwarded = mkOption {
+          type = types.bool;
+          description = ''
+            Whether to use the X-Forwarded-For HTTP header as the client IP.
+            This option is only valid for an 'http' listener.
+            It is useful when Synapse is running behind a reverse-proxy.
+          '';
+          default = true;
+        };
+        resources = mkOption {
+          type = types.listOf (types.submodule {
+            options = {
+              names = mkOption {
+                type = types.listOf (types.enum [
+                  "client"
+                  "consent"
+                  "federation"
+                  "health"
+                  "keys"
+                  "media"
+                  "metrics"
+                  "openid"
+                  "replication"
+                  "static"
+                ]);
+                description = "A list of resources to host on this port";
+                default = [ ];
+                example = [ "client" ];
+              };
+              compress = lib.mkEnableOption "HTTP compression for this resource";
+            };
+          });
+          default = [ { } ];
+          description = "The resources to make available on this listener";
+        };
+      };
+    };
+
+  in {
+    instances = mkOption {
+      type = types.attrsOf workerInstanceType;
+      default = { };
+      example = {
+        "federation_sender1" = {
+          settings = { };
+        };
+        "federation_receiver1" = {
+          settings = {
+            worker_listeners = [
+              { port = 8083;
+                resources = [ { names = [ "federation" ];} ];
+              }
+            ];
+          };
+        };
+      };
+      description = "The name of the worker and its configuration";
+    };
+  };
+
+  config = {
+    services.matrix-synapse.settings.instance_map = lib.mkIf (cfg.workers.instances != { }) {
+      main = let
+        host = lib.head mainReplicationListener.bind_addresses;
+      in {
+        host = if builtins.elem host [ "0.0.0.0" "::"] then "127.0.0.1" else host;
+        port = mainReplicationListener.port;
+      };
+    };
+
+    systemd.services = let
+      workerList = lib.mapAttrsToList lib.nameValuePair cfg.workers.instances;
+      workerConfig = worker: format.generate "matrix-synapse-worker-${worker.name}-config.yaml"
+        (worker.value.settings // { worker_name = worker.name; });
+      in builtins.listToAttrs (lib.flip map workerList (worker: {
+        name = "matrix-synapse-worker-${worker.name}";
+        value = {
+          description = "Matrix Synapse Worker";
+          partOf = [ "matrix-synapse.target" ];
+          wantedBy = [ "matrix-synapse.target" ];
+          after = [ "matrix-synapse.service" ];
+          requires = [ "matrix-synapse.service" ];
+          environment = {
+            PYTHONPATH = lib.makeSearchPathOutput "lib" cfg.package.python.sitePackages [
+              pluginsEnv
+            ];
+          } // lib.optionalAttrs (cfg.withJemalloc) {
+            LD_PRELOAD = "${pkgs.jemalloc}/lib/libjemalloc.so";
+          };
+          serviceConfig = {
+            Type = "notify";
+            User = "matrix-synapse";
+            Group = "matrix-synapse";
+            WorkingDirectory = cfg.dataDir;
+            ExecStartPre = pkgs.writers.writeBash "wait-for-synapse" ''
+              while ! systemctl is-active -q matrix-synapse.service; do
+                  sleep 1
+              done
+            '';
+            ExecStart = let
+              flags = lib.cli.toGNUCommandLineShell {} {
+                config-path = [ commonConfigFile (workerConfig worker) ] ++ cfg.extraConfigFiles;
+                keys-directory = cfg.dataDir;
+              };
+            in "${cfg.package}/bin/synapse_worker ${flags}";
+          };
+        };
+      }));
+    };
+  }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 790de7bbdc47..e67faab32fc6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -455,6 +455,7 @@ in {
   matrix-appservice-irc = handleTest ./matrix/appservice-irc.nix {};
   matrix-conduit = handleTest ./matrix/conduit.nix {};
   matrix-synapse = handleTest ./matrix/synapse.nix {};
+  matrix-synapse-workers = handleTest ./matrix/synapse-workers.nix {};
   mattermost = handleTest ./mattermost.nix {};
   mediatomb = handleTest ./mediatomb.nix {};
   mediawiki = handleTest ./mediawiki.nix {};
diff --git a/nixos/tests/matrix/synapse-workers.nix b/nixos/tests/matrix/synapse-workers.nix
new file mode 100644
index 000000000000..42a1af9f9943
--- /dev/null
+++ b/nixos/tests/matrix/synapse-workers.nix
@@ -0,0 +1,45 @@
+  import ../make-test-python.nix ({ pkgs, ... }:
+  {
+    name = "matrix-synapse-workers";
+    meta = {
+    maintainers = pkgs.matrix-synapse.meta.maintainers;
+    };
+
+    nodes = {
+      homeserver = { pkgs, nodes, ... }: {
+        services.postgresql = {
+          enable = true;
+          initialScript = pkgs.writeText "synapse-init.sql" ''
+            CREATE ROLE "matrix-synapse" WITH LOGIN PASSWORD 'synapse';
+            CREATE DATABASE "matrix-synapse" WITH OWNER "matrix-synapse"
+            TEMPLATE template0
+            LC_COLLATE = "C"
+            LC_CTYPE = "C";
+          '';
+        };
+
+        services.redis.servers."".enable = true;
+
+        services.matrix-synapse = {
+          enable = true;
+          settings = {
+            enable_registration = true;
+            enable_registration_without_verification = true;
+
+            federation_sender_instances = [ "federation_sender" ];
+          };
+          workers.instances = {
+            federation_sender = { };
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      homeserver.wait_for_unit("matrix-synapse.service");
+      homeserver.wait_for_unit("matrix-synapse-worker-federation_sender.service");
+    '';
+
+  })
