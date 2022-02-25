From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opensnitch: Add options to configure rules
Date: Fri, 25 Feb 2022 09:51:58 +0000
Message-ID: <161808.patch.704180777b30@nixpkgs.nixlore.dev>
In-Reply-To: <161808@nixpkgs.nixlore.dev>
References: <161808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161808/commits/704180777b3031947f1bc6f13a5ebf3937479420
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/security/opensnitch.nix  | 203 +++++++++++++++++-
 1 file changed, 202 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
index 1612b0edf016..034c3e74f1b5 100644
--- a/nixos/modules/services/security/opensnitch.nix
+++ b/nixos/modules/services/security/opensnitch.nix
@@ -5,10 +5,13 @@ with lib;
 let
   cfg = config.services.opensnitch;
   format = pkgs.formats.json {};
+  json = pkgs.formats.json {};
 in {
+
   options = {
     services.opensnitch = {
       enable = mkEnableOption (lib.mdDoc "Opensnitch application firewall");
+
       settings = mkOption {
         type = types.submodule {
           freeformType = format.type;
@@ -105,6 +108,193 @@ in {
           for details on supported values.
         '';
       };
+
+      # Values follow upstream default
+      # https://github.com/evilsocket/opensnitch/blob/master/daemon/default-config.json
+      # Documentation: https://github.com/evilsocket/opensnitch/wiki/Configurations
+      config = {
+
+        Server = {
+
+          Address = mkOption {
+            type = types.str;
+            default = "unix:///tmp/osui.sock";
+            description = ''
+              Unix socket path (unix:///tmp/osui.sock, the "unix:///" part is
+              mandatory) or TCP socket (192.168.1.100:50051).
+            '';
+          };
+
+          LogFile = mkOption {
+            type = types.path;
+            default = "/var/log/opensnitchd.log";
+            description = ''
+              File to write logs to (use /dev/stdout to write logs to standard
+              output).
+            '';
+          };
+
+        };
+
+        DefaultAction = mkOption {
+          type = types.enum [ "allow" "deny" ];
+          default = "deny";
+          description = ''
+            Default action whether to block or allow application network
+            access.
+          '';
+        };
+
+        DefaultDuration = mkOption {
+          type = types.enum [
+            "once" "always" "until restart" "30s" "5m" "15m" "30m" "1h"
+          ];
+          default = "once";
+          description = ''
+            Default duration of firewall rule.
+          '';
+        };
+
+        InterceptUnknown = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Wheter to intercept spare connections.
+          '';
+        };
+
+        ProcMonitorMethod = mkOption {
+          type = types.enum [ "ebpf" "proc" "ftrace" "audit" ];
+          default = "proc";
+          description = ''
+            Which process monitoring method to use.
+          '';
+        };
+
+        LogLevel = mkOption {
+          type = types.enum [ 0 1 2 3 4 ];
+          default = 1;
+          description = ''
+            Default log level from 0 to 4 (debug, info, important, warning,
+            error).
+          '';
+        };
+
+        Firewall = mkOption {
+          type = types.enum [ "iptables" "nftables" ];
+          default = "nftables";
+          description = ''
+            Which firewall backend to use.
+          '';
+        };
+
+        Stats = {
+
+          MaxEvents = mkOption {
+            type = types.int;
+            default = 150;
+            description = ''
+              Max events to send to the GUI.
+            '';
+          };
+
+          MaxStats = mkOption {
+            type = types.int;
+            default = 25;
+            description = ''
+              Max stats per item to keep in backlog.
+            '';
+          };
+
+        };
+
+      };
+
+      rules = mkOption {
+        type = types.attrsOf (types.either types.path (types.submodule {
+          options = {
+
+            precedence = mkOption {
+              type = types.bool;
+              default = false;
+              description = "Sets if a rule take precedence.";
+            };
+
+            action = mkOption {
+              type = types.enum [ "allow" "deny" ];
+              default = "allow";
+              description = "Whether to allow or deny network access.";
+            };
+
+            duration = mkOption {
+              type = types.enum [
+                "once" "always" "until restart" "30s" "5m" "15m" "30m" "1h"
+              ];
+              default = "always";
+              description = "Duration of firewall rule.";
+            };
+
+            operator = {
+
+              type = mkOption {
+                type = types.enum [ "simple" "regexp" ];
+                default = "simple";
+                description = ''
+                  Can be simple, in which case a simple == comparison will be
+                  performed, or regexp if the data field is a regular
+                  expression to match.
+                '';
+              };
+
+              operand = mkOption {
+                type = types.enum [
+                  "true" "process.path" "process.id" "process.command"
+                  "provess.env.ENV_VAR_NAME" "user.id" "protocol" "dest.ip"
+                  "dest.host" "dest.network" "dest.port" "lists.domains"
+                  "lists.domains_regexp" "lists.ips" "lists.nets" ];
+                default = "process.path";
+                description = "What element of the connection to compare.";
+              };
+
+              data = mkOption {
+                type = types.str;
+                description = ''
+                  The data to compare the operand to, can be a regular
+                  expression if type is regexp, or a path to a directory with
+                  list of IPs/domains in the case of lists.
+                '';
+                example = literalExpression ''"''${lib.getBin pkgs.firefox}/bin/firefox"'';
+              };
+
+            };
+
+          };
+        }));
+        default = {};
+        example = literalExpression ''
+          {
+            firefox = {
+              action = "allow";
+              duration = "until restart";
+              operator = {
+                data = "''${lib.getBin pkgs.firefox}/bin/firefox";
+              };
+            };
+            mpv = {
+              action = "deny";
+              duration = "always";
+              operator = {
+                executable = "''${lib.getBin pkgs.mpv}/bin/mpv";
+              };
+            };
+          }
+        '';
+        description = ''
+          Define set of rules for applications, whether to allow or deny
+          network acces for them.
+        '';
+      };
+
     };
   };
 
@@ -115,11 +305,22 @@ in {
 
     systemd = {
       packages = [ pkgs.opensnitch ];
-      services.opensnitchd.wantedBy = [ "multi-user.target" ];
+      services.opensnitchd = {
+        restartTriggers = [ config.environment.etc."opensnitchd/default-config.json".source ];
+        wantedBy = [ "multi-user.target" ];
+      };
+    };
+
+    environment.etc."opensnitchd/default-config.json" = {
+      source = json.generate "default-config.json" cfg.config;
     };
 
     environment.etc."opensnitchd/default-config.json".source = format.generate "default-config.json" cfg.settings;
+    # Upstream documentation on rule file format
+    # https://github.com/evilsocket/opensnitch/wiki/Rules
 
   };
+
+  meta.maintainers = with maintainers; [ onny ];
 }
 
