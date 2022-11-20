From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: nixos/gotosocial: init
Date: Sun, 20 Nov 2022 23:38:11 +0000
Message-ID: <202110.patch.aba58834e329@nixpkgs.nixlore.dev>
In-Reply-To: <202110@nixpkgs.nixlore.dev>
References: <202110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202110/commits/aba58834e3297f2342e111a1fefa02c8b0f717a5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/gotosocial.nix  | 162 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/gotosocial.nix           |  23 +++
 4 files changed, 187 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/gotosocial.nix
 create mode 100644 nixos/tests/web-apps/gotosocial.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 82eec40ecf10..60a37142cff5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1134,6 +1134,7 @@
   ./services/web-apps/galene.nix
   ./services/web-apps/gerrit.nix
   ./services/web-apps/gotify-server.nix
+  ./services/web-apps/gotosocial.nix
   ./services/web-apps/grocy.nix
   ./services/web-apps/healthchecks.nix
   ./services/web-apps/hedgedoc.nix
diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
new file mode 100644
index 000000000000..03708a938e09
--- /dev/null
+++ b/nixos/modules/services/web-apps/gotosocial.nix
@@ -0,0 +1,162 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.gotosocial;
+  settingsFormat = pkgs.formats.yaml {};
+  doMkUser = (cfg.user == "gotosocial") && (cfg.group == "gotosocial");
+
+  defaultSettings = {
+    application-name = "gotosocial";
+    host = "localhost";
+    #bind-address = "[::]";
+    bind-address = "127.0.0.1";
+    port = 8080;
+    storage-local-base-path = "/var/lib/gotosocial/storage";
+    db-type = "postgres";
+    db-address = "/run/postgresq"; # TODO: socket?
+    db-port = 5432;
+    db-database = "gotosocial";
+    db-user = "gotosocial";
+    db-password = "";
+    db-tls-mode = "disable";
+  };
+  setting = defaultSettings // cfg.settings;
+
+in {
+  options.services.gotosocial = {
+      enable = lib.mkEnableOption (lib.mdDoc "GotoSocial, a ActivityPub server");
+
+      package = lib.mkPackageOption pkgs "gotosocial" {};
+
+      extraGroups = lib.mkOption {
+        description = lib.mdDoc "GotoSocials auxiliary groups.";
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [ "todo" ];
+      };
+
+      extraArgs = lib.mkOption {
+        description = lib.mdDoc ''
+          Extra command line arguments to pass to the GotoSocial daemon.
+          Refer to `gotosocial --help`.
+        '';
+        type = with lib.types; listOf str;
+        default = [ ];
+        example = [ "--media-image-max-size" "2097152" ];
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Open the configured port in the firewall.
+          We highly reccommend using a reverse proxy instead.
+        '';
+      };
+
+      setupDB = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether to setup a local postgres database and populate the
+          `db-type` fields in `services.gotosocial.settings`.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = settingsFormat.type;
+        description = lib.mdDoc ''
+          Contents of the GotoSocial YAML config.
+          Please refer to the
+          [documentation](https://docs.gotosocial.org/en/latest/configuration/)
+          and
+          [example config](https://github.com/superseriousbusiness/gotosocial/blob/main/example/config.yaml).
+          _Note_: the `example` keys are set by default, and
+          the `db-type` fields are set automatically if `services.gotosocial.setupDB` is true.
+        '';
+        default = {};
+        example = lib.filterAttrs (key: val: (builtins.substring 0 7 val) != "db-type"  ) defaultSettings;
+      };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services.gotosocial = {
+      description = "GotoSocial Server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ]
+        ++ lib.optional cfg.setupDB "postgresql.service";
+      requires = lib.mkIf cfg.setupDB [ "postgresql.service" ];
+
+      script = lib.escapeShellArgs ([
+        "${cfg.package}/bin/gotosocial"
+        "--config-path"
+          (settingsFormat.generate "gotosocial-config.yaml" setting)
+        "server"
+        "start"
+      ] ++ cfg.extraArgs);
+
+      serviceConfig = rec {
+        User = "gotosocial";
+        Group = "gotosocial";
+        DynamicUser = true;
+        SupplementaryGroups = cfg.extraGroups;
+        StateDirectory = "gotosocial";
+        #WorkingDirectory = # TODO
+        Restart = "on-failure";
+
+        # Security options:
+        # Based on https://github.com/superseriousbusiness/gotosocial/blob/4cd00d546c495b085487d11f2fe2c4928600dc10/example/gotosocial.service
+
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        DevicePolicy = "closed";
+        ProtectSystem = "full";
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        LockPersonality = true;
+        SystemCallFilter = [ "@clock" "@debug" "@module" "@mount" "@obsolete" "@reboot" "@setuid" "@swa" ];
+
+        CapabilityBoundingSet = [
+          "CAP_RAWIO" "CAP_MKNOD"
+          "CAP_AUDIT_CONTROL" "CAP_AUDIT_READ" "CAP_AUDIT_WRITE"
+          "CAP_SYS_BOOT" "CAP_SYS_TIME" "CAP_SYS_MODULE" "CAP_SYS_PACCT"
+          "CAP_LEASE" "CAP_LINUX_IMMUTABLE" "CAP_IPC_LOCK"
+          "CAP_BLOCK_SUSPEND" "CAP_WAKE_ALARM"
+          "CAP_SYS_TTY_CONFIG"
+          "CAP_MAC_ADMIN" "CAP_MAC_OVERRIDE"
+          "CAP_NET_ADMIN" "CAP_NET_BROADCAST" "CAP_NET_RAW"
+          "CAP_SYS_ADMIN" "CAP_SYS_PTRACE" "CAP_SYSLOG"
+        ];
+
+        # We might need this if running as non-root on a privileged port (below 1024)
+        #AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+      };
+    };
+
+    services.postgresql = lib.mkIf cfg.setupDB {
+      enable = true;
+      ensureDatabases = [ "gotosocial" ];
+      ensureUsers = [
+        {
+          name = "gotosocial";
+          ensurePermissions."DATABASE gotosocial" = "ALL PRIVILEGES";
+        }
+      ];
+      #authentication = ''
+      #  local gotosocial gotosocial peer map=gotosocial
+      #'';
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ setting.port ];
+    };
+
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a041faa8feb2..ebbe9bb76c7a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -254,6 +254,7 @@ in {
   gollum = handleTest ./gollum.nix {};
   google-oslogin = handleTest ./google-oslogin {};
   gotify-server = handleTest ./gotify-server.nix {};
+  gotosocial = handleTest ./web-apps/gotosocial.nix {};
   grafana = handleTest ./grafana {};
   grafana-agent = handleTest ./grafana-agent.nix {};
   graphite = handleTest ./graphite.nix {};
diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
new file mode 100644
index 000000000000..fd10cea3bf79
--- /dev/null
+++ b/nixos/tests/web-apps/gotosocial.nix
@@ -0,0 +1,23 @@
+import ../make-test-python.nix ({ lib, ... }:
+
+with lib;
+
+{
+  name = "gotosocial";
+  meta.maintainers = with maintainers; [ pbsds ];
+
+  nodes.machine = { pkgs, ... }: {
+    environment.systemPackages = with pkgs; [ jq ];
+    services.gotosocial = {
+      enable = true;
+      settings.port = 31337;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("gotosocial.service")
+    machine.wait_for_unit("postgres.service")
+    machine.wait_for_open_port(31337)
+    machine.succeed("curl http://localhost:31337/api/version")
+  '';
+})
