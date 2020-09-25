From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xonotic: init
Date: Fri, 25 Sep 2020 11:48:35 +0000
Message-ID: <98739.patch.0efec09375ae@nixpkgs.nixlore.dev>
In-Reply-To: <98739@nixpkgs.nixlore.dev>
References: <98739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98739/commits/0efec09375ae9fa0f869a13d98493ee97c5f53bf
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/games/xonotic.nix | 142 +++++++++++++++++++++++
 2 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/games/xonotic.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 96529424e8f1..a6d0046d7c33 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -342,6 +342,7 @@
   ./services/games/openarena.nix
   ./services/games/teeworlds.nix
   ./services/games/terraria.nix
+  ./services/games/xonotic.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
   ./services/hardware/bluetooth.nix
diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
new file mode 100644
index 000000000000..70db8a17c2b0
--- /dev/null
+++ b/nixos/modules/services/games/xonotic.nix
@@ -0,0 +1,142 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkEnableOption mkIf mkOption types;
+
+  cfg = config.services.xonotic;
+
+  toCfg = lib.generators.toKeyValue {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString = v:
+        if builtins.isBool v then
+          "${toString v}"
+        else if builtins.isString v then
+          ''"${v}"''
+        else
+          lib.generators.mkValueStringDefault { } v;
+    } " ";
+  };
+
+  toConfig = config: toCfg config;
+
+  writeConfig = { config, extraConfig }:
+    pkgs.writeText "server.cfg" ''
+      ${toConfig config}
+      ${extraConfig}
+    '';
+
+  serverModule = types.submodule ({ name, ... }: {
+    options = {
+      config = mkOption {
+        type = with types; attrsOf (oneOf [ str int bool ]);
+        description = ''
+          server config, see
+          <link xlink:href="https://github.com/xonotic/xonotic/wiki/basic-server-configuration">https://github.com/xonotic/xonotic/wiki/basic-server-configuration</link>
+          and
+          <link xlink:href="https://xonotic.org/tools/cacs/#0a/0/">https://xonotic.org/tools/cacs/#0a/0/</link>
+        '';
+        default = {
+          hostname = name;
+          port = 26000;
+        };
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        description = "Extra config written to server.cfg.";
+        example = ''
+          duel
+        '';
+        default = "";
+      };
+
+      preStart = mkOption {
+        type = types.lines;
+        description = "command to execute before starting xonotic";
+        example = ''ln -s ./warfare.pk3 ./data/maps''; # TODO: validate on how to install a map
+        default = "";
+      };
+
+      openFirewall = (mkEnableOption "open udp port for xonotic");
+
+      package = mkOption {
+        type = types.package;
+        description = "xonotic package";
+        default = pkgs.xonotic-dedicated;
+      };
+    };
+  });
+in {
+  options = {
+    services.xonotic = {
+      servers = mkOption {
+        type = types.attrsOf serverModule;
+        default = { };
+        description = "available servers";
+      };
+
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/xonotic";
+        description = "user home of the xonotic server user";
+      };
+    };
+  };
+
+  config = mkIf (cfg.servers != { }) {
+    assertions = lib.flatten (lib.mapAttrsToList (name: config: [
+      {
+        assertion = (config.config ? hostname
+          && builtins.isString config.config.hostname && config.config.hostname
+          != "");
+        message = "You must provide a hostname for ${name}!";
+      }
+      {
+        assertion = (config.config ? port && builtins.isInt config.config.port
+          && config.config.port != 0);
+        message = "You must provide a port for ${name}!";
+      }
+    ]) cfg.servers);
+
+    users.users.xonotic = {
+      description = "xonetic server service user";
+      home = cfg.dataDir;
+      isSystemUser = true;
+    };
+
+    networking.firewall.allowedUDPPorts = let
+      firewallServers =
+        lib.filterAttrs (name: host: host.openFirewall) cfg.servers;
+    in lib.mapAttrsToList (name: host: host.config.port) cfg.servers;
+
+    systemd.tmpfiles.rules =
+      let makeRule = name: host: "Q ${cfg.dataDir}/${name} 750 xonotic - - -";
+      in lib.mapAttrsToList (name: host: makeRule name host) cfg.servers
+      ++ [ "Q ${cfg.dataDir} 750 xonotic - - -" ];
+
+    systemd.services = (lib.mapAttrs' (name: config:
+      let userDir = "${cfg.dataDir}/${name}";
+      in lib.nameValuePair "xonotic-${name}" {
+        description = "Xonotic server ${config.config.hostname}";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+
+        serviceConfig = {
+          ExecStart =
+            "${config.package}/bin/xonotic-dedicated -userdir ${userDir}";
+          Restart = "always";
+          User = "xonotic";
+          WorkingDirectory = userDir;
+        };
+
+        preStart =
+          let configFile = writeConfig { inherit (config) config extraConfig; };
+          in ''
+            mkdir -p ${userDir}/data/
+            ln -sf ${configFile} ${userDir}/data/server.cfg
+
+            ${config.preStart}
+          '';
+      }) cfg.servers);
+  };
+}
