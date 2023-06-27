From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tahoe: Migrate to RFC42 and add better secret handling
Date: Tue, 27 Jun 2023 17:18:42 +0000
Message-ID: <240166.patch.9839be82933a@nixpkgs.nixlore.dev>
In-Reply-To: <240166@nixpkgs.nixlore.dev>
References: <240166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240166/commits/9839be82933ab4e64a7530f64b80b47b206cc04d
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/tahoe.nix    | 367 +++++++-----------
 1 file changed, 147 insertions(+), 220 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 14c0a3d4725f..042f249a3f46 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -3,6 +3,7 @@
 with lib;
 let
   cfg = config.services.tahoe;
+  format = pkgs.formats.ini { };
 in
   {
     options.services.tahoe = {
@@ -10,174 +11,148 @@ in
         default = {};
         type = with types; attrsOf (submodule {
           options = {
-            nickname = mkOption {
-              type = types.str;
-              description = lib.mdDoc ''
-                The nickname of this Tahoe introducer.
-              '';
-            };
-            tub.port = mkOption {
-              default = 3458;
-              type = types.port;
-              description = lib.mdDoc ''
-                The port on which the introducer will listen.
-              '';
-            };
-            tub.location = mkOption {
-              default = null;
-              type = types.nullOr types.str;
-              description = lib.mdDoc ''
-                The external location that the introducer should listen on.
-
-                If specified, the port should be included.
-              '';
+            settings = mkOption {
+              type = types.submodule {
+                freeformType = format.type;
+                options = {
+                  node.nickname = mkOption {
+                    type = types.str;
+                    description = "The nickname of this Tahoe introducer.";
+                  };
+                  node."tub.port" = mkOption {
+                    default = 3458;
+                    type = types.port;
+                    description = "The port on which the introducer will listen.";
+                  };
+                  node."tub.location" = mkOption {
+                    type = types.nullOr types.str;
+                    description = ''
+                      The external location that the introducer should listen on.
+                      If specified, the port should be included.
+                    '';
+                  };
+                };
+              };
+              description = "Freeform settings for the introducer";
             };
             package = mkOption {
-              default = pkgs.tahoelafs;
-              defaultText = literalExpression "pkgs.tahoelafs";
+              default = pkgs.tahoe-lafs;
+              defaultText = literalExpression "pkgs.tahoe-lafs";
               type = types.package;
-              description = lib.mdDoc ''
-                The package to use for the Tahoe LAFS daemon.
-              '';
+              description = "The package to use for the Tahoe LAFS daemon.";
             };
           };
         });
-        description = lib.mdDoc ''
-          The Tahoe introducers.
-        '';
+        description = lib.mdDoc "The Tahoe introducers.";
       };
       nodes = mkOption {
         default = {};
-        type = with types; attrsOf (submodule {
+        type = with types; attrsOf (submodule ({name, config, ...}: {
           options = {
-            nickname = mkOption {
-              type = types.str;
-              description = lib.mdDoc ''
-                The nickname of this Tahoe node.
-              '';
-            };
-            tub.port = mkOption {
-              default = 3457;
-              type = types.port;
-              description = lib.mdDoc ''
-                The port on which the tub will listen.
-
-                This is the correct setting to tweak if you want Tahoe's storage
-                system to listen on a different port.
-              '';
-            };
-            tub.location = mkOption {
-              default = null;
-              type = types.nullOr types.str;
-              description = lib.mdDoc ''
-                The external location that the node should listen on.
-
-                This is the setting to tweak if there are multiple interfaces
-                and you want to alter which interface Tahoe is advertising.
-
-                If specified, the port should be included.
-              '';
-            };
-            web.port = mkOption {
-              default = 3456;
-              type = types.port;
-              description = lib.mdDoc ''
-                The port on which the Web server will listen.
-
-                This is the correct setting to tweak if you want Tahoe's WUI to
-                listen on a different port.
-              '';
-            };
-            client.introducer = mkOption {
-              default = null;
-              type = types.nullOr types.str;
-              description = lib.mdDoc ''
-                The furl for a Tahoe introducer node.
-
-                Like all furls, keep this safe and don't share it.
-              '';
-            };
-            client.helper = mkOption {
-              default = null;
-              type = types.nullOr types.str;
-              description = lib.mdDoc ''
-                The furl for a Tahoe helper node.
-
-                Like all furls, keep this safe and don't share it.
-              '';
-            };
-            client.shares.needed = mkOption {
-              default = 3;
-              type = types.int;
-              description = lib.mdDoc ''
-                The number of shares required to reconstitute a file.
-              '';
+            settings = mkOption {
+              type = types.submodule {
+                freeformType = format.type;
+                options = {
+                  node.nickname = mkOption {
+                    type = types.str;
+                    description = "Value to display in management tools.";
+                    default = name;
+                  };
+                  node."tub.port" = mkOption {
+                    type = types.oneOf [ types.str types.port (types.enum [ "disabled" null ]) ];
+                    description = "A twisted server endpoint specification for receiving connections from other nodes.";
+                    example = "tcp:12345:interface=127.0.0.1";
+                    default = 3457;
+                  };
+                  node."tub.location" = mkOption {
+                    type = types.either types.str (types.enum [ "disabled" null ]);
+                    description = "comma separated connection strings that can be reached publically.";
+                    example = "tcp:mynode.example.com:3457,AUTO";
+                    default = "AUTO";
+                  };
+                  node."web.port" = mkOption {
+                    type = types.nullOr (types.either types.str types.port);
+                    description = "Twisted strport specification for webui and REST-api.";
+                    example = "tcp:3456:interface=127.0.0.1";
+                    default = 3456;
+                  };
+                  client."shares.needed" = mkOption {
+                    type = types.ints.between 1 256;
+                    description = "Default amount of shares needed to reconstruct an uploaded file.";
+                    default = 3;
+                  };
+                  client."shares.total" = mkOption {
+                    type = types.ints.between 1 256;
+                    description = "Default amount of shares a file is split into.";
+                    default = 10;
+                  };
+                  client."shares.happy" = mkOption {
+                    type = types.ints.positive;
+                    description = ''
+                      How spread out should your shares be.
+                      Can be smaller than needed, but not more than amount of servers available.";
+                    '';
+                    default = 7;
+                  };
+                  client."mutable.format" = mkOption {
+                    type = types.enum [ "sdmf" "mdmf" ];
+                    description = ''
+                      What format to save mutable files in.
+                      SDMF is useful when some nodes on your network run an older version of Tahoe-LAFS.
+                      MDMF supports inplace modification and streaming downloads.
+                    '';
+                    default = "sdmf";
+                  };
+                  storage.enabled = mkEnableOption "storage service";
+                  storage.anonymous = mkOption {
+                    type = types.bool;
+                    description = "Whether to expose storage with just the FURL and no other authentication.";
+                    default = true;
+                  };
+                  storage.reserved_space = mkOption {
+                    type = types.str;
+                    description = "The minimum amount of free disk space to keep.";
+                    default = "1G";
+                  };
+                  helper.enabled = mkEnableOption "helper service";
+                  sftpd.enabled = mkEnableOption "sftpd service";
+                  sftpd.port = mkOption {
+                    type = types.nullOr types.str;
+                    description = "A twisted connection string to listen on for the sftpd service.";
+                    example = "tcp:8022:interface=127.0.0.1";
+                    default = null;
+                  };
+                  sftpd.host_pubkey_file = mkOption {
+                    type = types.nullOr types.path;
+                    description = "Path to ssh public key to use for the service.";
+                    default = null;
+                  };
+                  sftpd.host_privkey_file = mkOption {
+                    type = types.nullOr types.path;
+                    description = "Path to ssh private key to use for the service.";
+                    default = null;
+                  };
+                };
+              };
+              description = "freeform options for a normal tahoe-lafs node";
             };
-            client.shares.happy = mkOption {
-              default = 7;
-              type = types.int;
-              description = lib.mdDoc ''
-                The number of distinct storage nodes required to store
-                a file.
-              '';
-            };
-            client.shares.total = mkOption {
-              default = 10;
-              type = types.int;
-              description = lib.mdDoc ''
-                The number of shares required to store a file.
-              '';
-            };
-            storage.enable = mkEnableOption (lib.mdDoc "storage service");
-            storage.reservedSpace = mkOption {
-              default = "1G";
-              type = types.str;
-              description = lib.mdDoc ''
-                The amount of filesystem space to not use for storage.
-              '';
-            };
-            helper.enable = mkEnableOption (lib.mdDoc "helper service");
-            sftpd.enable = mkEnableOption (lib.mdDoc "SFTP service");
-            sftpd.port = mkOption {
+            client.introducersFile = mkOption {
+              type = types.nullOr types.path;
+              description = "Path to a secret file containing introducers, will be placed in private/introducers.yaml";
               default = null;
-              type = types.nullOr types.int;
-              description = lib.mdDoc ''
-                The port on which the SFTP server will listen.
-
-                This is the correct setting to tweak if you want Tahoe's SFTP
-                daemon to listen on a different port.
-              '';
             };
-            sftpd.hostPublicKeyFile = mkOption {
-              default = null;
+            client.helperFile = mkOption {
               type = types.nullOr types.path;
-              description = lib.mdDoc ''
-                Path to the SSH host public key.
-              '';
-            };
-            sftpd.hostPrivateKeyFile = mkOption {
+              description = "Secret file containing a furl to use as a helper.";
               default = null;
-              type = types.nullOr types.path;
-              description = lib.mdDoc ''
-                Path to the SSH host private key.
-              '';
             };
-            sftpd.accounts.file = mkOption {
-              default = null;
+            sftpd.accountsFile = mkOption {
               type = types.nullOr types.path;
-              description = lib.mdDoc ''
-                Path to the accounts file.
-              '';
-            };
-            sftpd.accounts.url = mkOption {
+              description = "Path to the accounts file. Will be copied to private/accounts";
               default = null;
-              type = types.nullOr types.str;
-              description = lib.mdDoc ''
-                URL of the accounts server.
-              '';
             };
             package = mkOption {
-              default = pkgs.tahoelafs;
+              default = pkgs.tahoe-lafs;
               defaultText = literalExpression "pkgs.tahoelafs";
               type = types.package;
               description = lib.mdDoc ''
@@ -185,10 +160,8 @@ in
               '';
             };
           };
-        });
-        description = lib.mdDoc ''
-          The Tahoe nodes.
-        '';
+        }));
+        description = "The Tahoe nodes.";
       };
     };
     config = mkMerge [
@@ -197,25 +170,13 @@ in
           etc = flip mapAttrs' cfg.introducers (node: settings:
             nameValuePair "tahoe-lafs/introducer-${node}.cfg" {
               mode = "0444";
-              text = ''
-                # This configuration is generated by Nix. Edit at your own
-                # peril; here be dragons.
-
-                [node]
-                nickname = ${settings.nickname}
-                tub.port = ${toString settings.tub.port}
-                ${optionalString (settings.tub.location != null)
-                  "tub.location = ${settings.tub.location}"}
-              '';
+              source = format.generate "tahoe-lafs-introducer" settings.settings;
             });
           # Actually require Tahoe, so that we will have it installed.
           systemPackages = flip mapAttrsToList cfg.introducers (node: settings:
             settings.package
           );
         };
-        # Open up the firewall.
-        # networking.firewall.allowedTCPPorts = flip mapAttrsToList cfg.introducers
-        #   (node: settings: settings.tub.port);
         systemd.services = flip mapAttrs' cfg.introducers (node: settings:
           let
             pidfile = "/run/tahoe.introducer-${node}.pid";
@@ -260,65 +221,28 @@ in
           nameValuePair "tahoe.introducer-${node}" {
             description = "Tahoe node user for introducer ${node}";
             isSystemUser = true;
+            group = "tahoe.introducer-${node}";
           });
+        users.groups = flip mapAttrs' cfg.nodes (node: _:
+          nameValuePair "tahoe.introducer-${node}" { });
       })
       (mkIf (cfg.nodes != {}) {
         environment = {
           etc = flip mapAttrs' cfg.nodes (node: settings:
             nameValuePair "tahoe-lafs/${node}.cfg" {
               mode = "0444";
-              text = ''
-                # This configuration is generated by Nix. Edit at your own
-                # peril; here be dragons.
-
-                [node]
-                nickname = ${settings.nickname}
-                tub.port = ${toString settings.tub.port}
-                ${optionalString (settings.tub.location != null)
-                  "tub.location = ${settings.tub.location}"}
-                # This is a Twisted endpoint. Twisted Web doesn't work on
-                # non-TCP. ~ C.
-                web.port = tcp:${toString settings.web.port}
-
-                [client]
-                ${optionalString (settings.client.introducer != null)
-                  "introducer.furl = ${settings.client.introducer}"}
-                ${optionalString (settings.client.helper != null)
-                  "helper.furl = ${settings.client.helper}"}
-
-                shares.needed = ${toString settings.client.shares.needed}
-                shares.happy = ${toString settings.client.shares.happy}
-                shares.total = ${toString settings.client.shares.total}
-
-                [storage]
-                enabled = ${boolToString settings.storage.enable}
-                reserved_space = ${settings.storage.reservedSpace}
-
-                [helper]
-                enabled = ${boolToString settings.helper.enable}
-
-                [sftpd]
-                enabled = ${boolToString settings.sftpd.enable}
-                ${optionalString (settings.sftpd.port != null)
-                  "port = ${toString settings.sftpd.port}"}
-                ${optionalString (settings.sftpd.hostPublicKeyFile != null)
-                  "host_pubkey_file = ${settings.sftpd.hostPublicKeyFile}"}
-                ${optionalString (settings.sftpd.hostPrivateKeyFile != null)
-                  "host_privkey_file = ${settings.sftpd.hostPrivateKeyFile}"}
-                ${optionalString (settings.sftpd.accounts.file != null)
-                  "accounts.file = ${settings.sftpd.accounts.file}"}
-                ${optionalString (settings.sftpd.accounts.url != null)
-                  "accounts.url = ${settings.sftpd.accounts.url}"}
-              '';
+              source = let placeholderFile = lib.pipe settings.settings [
+                (s: lib.recursiveUpdate
+                  (lib.optionalAttrs (settings.client.helperFile != null) { client."helper.furl" = "@CLIENT_HELPER_FURL@"; })
+                  s)
+              ];
+              in format.generate "tahoe-lafs-node" placeholderFile;
             });
           # Actually require Tahoe, so that we will have it installed.
-          systemPackages = flip mapAttrsToList cfg.nodes (node: settings:
-            settings.package
-          );
+#          systemPackages = flip mapAttrsToList cfg.nodes (node: settings:
+#            settings.package
+#          );
         };
-        # Open up the firewall.
-        # networking.firewall.allowedTCPPorts = flip mapAttrsToList cfg.nodes
-        #   (node: settings: settings.tub.port);
         systemd.services = flip mapAttrs' cfg.nodes (node: settings:
           let
             pidfile = "/run/tahoe.${node}.pid";
@@ -347,20 +271,23 @@ in
                 tahoe create-node --hostname=localhost ${lib.escapeShellArg nodedir}
               fi
 
-              # Tahoe has created a predefined tahoe.cfg which we must now
-              # scribble over.
-              # XXX I thought that a symlink would work here, but it doesn't, so
-              # we must do this on every prestart. Fixes welcome.
-              # rm ${nodedir}/tahoe.cfg
-              # ln -s /etc/tahoe-lafs/${lib.escapeShellArg node}.cfg ${nodedir}/tahoe.cfg
               cp /etc/tahoe-lafs/${lib.escapeShellArg node}.cfg ${lib.escapeShellArg nodedir}/tahoe.cfg
+            '' + lib.optionalString (settings.client.helperFile != null) ''
+              ${pkgs.replace-secret}/bin/replace-secret '@CLIENT_HELPER_FURL@' ${settings.client.helperFile} ${lib.escapeShellArg nodedir}/tahoe.cfg
+            '' + lib.optionalString (settings.client.introducersFile != null) ''
+              cp "${config.settings.client.introducersFile}" ${lib.escapeShellArg nodedir}/private/introducers.yaml
+            '' + lib.optionalString (settings.sftpd.accountsFile != null) ''
+              cp "${config.settings.client.introducersFile}" ${lib.escapeShellArg nodedir}/private/accounts
             '';
           });
         users.users = flip mapAttrs' cfg.nodes (node: _:
           nameValuePair "tahoe.${node}" {
             description = "Tahoe node user for node ${node}";
             isSystemUser = true;
+            group = "tahoe.${node}";
           });
+        users.groups = flip mapAttrs' cfg.nodes (node: _:
+          nameValuePair "tahoe.${node}" { });
       })
     ];
   }
