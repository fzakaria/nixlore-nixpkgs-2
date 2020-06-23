From: "Matt Layher" <mdlayher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mbim-network: init
Date: Tue, 23 Jun 2020 19:16:26 +0000
Message-ID: <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
In-Reply-To: <91372@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372/commits/e39e79017bc8e1a8e51b99dfde27572248007dc3
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matt Layher <mdlayher@gmail.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/mbim-network.nix      | 124 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 nixos/modules/services/networking/mbim-network.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0dba92f60c7e..f2c1a7ca2ef4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -652,6 +652,7 @@
   ./services/networking/mailpile.nix
   ./services/networking/magic-wormhole-mailbox-server.nix
   ./services/networking/matterbridge.nix
+  ./services/networking/mbim-network.nix
   ./services/networking/mjpg-streamer.nix
   ./services/networking/minidlna.nix
   ./services/networking/miniupnpd.nix
diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
new file mode 100644
index 000000000000..963e7d84e750
--- /dev/null
+++ b/nixos/modules/services/networking/mbim-network.nix
@@ -0,0 +1,124 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.mbim-network;
+
+  # Transforms "/dev/cdc-wdm0" into "mbim-network-dev-cdc-wdm0" for file and
+  # systemd unit names.
+  cleanName = name: "mbim-network${replaceStrings [ "/" ] [ "-" ] name}";
+
+  makeSystemdUnit = dcfg: name:
+    let
+      path = getBin pkgs.libmbim;
+
+      # Config file format defined in 'man 1 mbim-network'.
+      configFile = with dcfg;
+        pkgs.writeText "${cleanName name}.conf" ''
+          APN=${apn}
+          PROXY=${if cfg.proxy then "yes" else "no"}
+          ${optionalString (apnUser != "") "APN_USER=${apnUser}"}
+          ${optionalString (apnPass != "") "APN_PASS=${apnPass}"}
+          ${optionalString (apnAuth != "") "APN_AUTH=${apnAuth}"}
+        '';
+
+      # Mimic the format of the commands run by mbim-network, including the
+      # optional use of mbim-proxy.
+      cliCmd = "${path}/bin/mbimcli -d ${name}${optionalString cfg.proxy " --device-open-proxy"}";
+      netCmd = "${path}/bin/mbim-network --profile ${configFile} ${name}";
+    in {
+      description = "mbim-network for '${name}'";
+      wantedBy = [ "multi-user.target" ];
+      path = [ path ];
+
+      serviceConfig = {
+        # 'mbim-network start' is a one-shot command which establishes the proper
+        # state for MBIM modem communications. The equivalent 'stop' command
+        # tears down the connection when the systemd unit stopped.
+        User = "root";
+        Type = "oneshot";
+        RemainAfterExit = "yes";
+        ExecStart = "${netCmd} start";
+        ExecStop = "${netCmd} stop";
+      };
+
+      # Ensure the connection was started and an IP configuration can be fetched.
+      postStart = ''
+        ${netCmd} status | grep -q 'Status: activated'
+        ${cliCmd} --query-ip-configuration
+      '';
+      postStop = "${netCmd} status | grep -q 'Status: deactivated'";
+    };
+in {
+  options.services.mbim-network = {
+    # Allow configuring zero or more MBIM devices with differing configurations.
+    devices = mkOption {
+      default = { };
+      example = { "/dev/cdc-wdm0".apn = "internet"; };
+      description = ''
+        Each attribute of this option specifies an MBIM device (example:
+        "/dev/cdc-wdm0") which will be managed by a systemd unit (example:
+        "mbim-network-dev-cdc-wdm0".
+      '';
+      type = with types;
+        attrsOf (submodule {
+          options = {
+            apn = mkOption {
+              type = types.str;
+              example = "internet";
+              description = ''
+                The Access Point Name (APN) to use when starting mbim-network for
+                this device. For a list of common APN values, see
+                <link xlink:href="https://customer.cradlepoint.com/s/article/access-point-names-by-carrier"/>.
+              '';
+            };
+
+            apnUser = mkOption {
+              type = types.str;
+              default = "";
+              example = "user";
+              description =
+                "An optional username to use for APN authentication.";
+            };
+
+            apnPass = mkOption {
+              type = types.str;
+              default = "";
+              example = "password";
+              description = ''
+                An optional password to use for APN authentication. Note that any
+                password specified here will be persisted world-readable in
+                the Nix store.
+              '';
+            };
+
+            apnAuth = mkOption {
+              type = types.enum [ "" "PAP" "CHAP" "MSCHAPV2" ];
+              default = "";
+              description = ''
+                An optional authentication protocol to use for APN authentication:
+                one of "" (none), "PAP", "CHAP", or "MSCHAPV2".
+              '';
+            };
+          };
+        });
+    };
+
+    proxy = mkOption {
+      type = types.bool;
+      # It seems that mbim-proxy greatly improves the responsiveness of
+      # mbimcli commands, so we should encourage users to use it by default.
+      default = true;
+      description =
+        "Whether or not to spawn mbim-proxy to proxy communications with MBIM devices.";
+    };
+  };
+
+  # For each configured device, create a systemd unit to run mbim-network.
+  config = mkIf (cfg.devices != { }) {
+    systemd.services = listToAttrs (mapAttrsFlatten
+      (name: value: nameValuePair (cleanName name) (makeSystemdUnit value name))
+      cfg.devices);
+  };
+}
