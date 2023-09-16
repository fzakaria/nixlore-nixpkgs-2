From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/keylime: init keylime services
Date: Sat, 16 Sep 2023 21:38:11 +0000
Message-ID: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
In-Reply-To: <255540@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540/commits/8e95db81aed5a9b93b001fd2d28b3c25f573b829
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 +
 .../services/security/keylime-agent.nix       |  83 ++++++++++++++
 nixos/modules/services/security/keylime.nix   | 103 ++++++++++++++++++
 3 files changed, 188 insertions(+)
 create mode 100644 nixos/modules/services/security/keylime-agent.nix
 create mode 100644 nixos/modules/services/security/keylime.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 84bc189bd55f..82306f766744 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1142,6 +1142,8 @@
   ./services/security/hologram-server.nix
   ./services/security/infnoise.nix
   ./services/security/kanidm.nix
+  ./services/security/keylime.nix
+  ./services/security/keylime-agent.nix
   ./services/security/munge.nix
   ./services/security/nginx-sso.nix
   ./services/security/oauth2_proxy.nix
diff --git a/nixos/modules/services/security/keylime-agent.nix b/nixos/modules/services/security/keylime-agent.nix
new file mode 100644
index 000000000000..2aeb20fc41c4
--- /dev/null
+++ b/nixos/modules/services/security/keylime-agent.nix
@@ -0,0 +1,83 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.keylime-agent;
+in
+{
+  options = {
+    services.keylime-agent = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = lib.mdDoc "Whether to enable keylime-agent service.";
+      };
+
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/keylime/";
+        defaultText = literalExpression "/var/lib/keylime/";
+        description = lib.mdDoc "State directory for keylime";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "keylime";
+        description = lib.mdDoc "User which runs keylime.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "tss";
+        description = lib.mdDoc "Group which runs keylime.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc."keylime/agent.conf".source = "${pkgs.rust-keylime}/etc/keylime/agent.conf";
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.stateDir} 0770 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.stateDir}/cv_ca 0770 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    systemd.services.keylime-agent = {
+      description = "Keylime configuration filesystem";
+      after = [ "network-online.target" "tpm2-abrmd.service" ];
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "var-lib-keylime-secure.mount" "tpm2-abrmd.service" ];
+      unitConfig = {
+        StartLimitIntervalSec = 10;
+        StartLimitBurst = 5;
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.rust-keylime}/bin/keylime_agent";
+        TimeoutSec = 60;
+        Restart = "on-failure";
+        RestartSec = 120;
+        Environment="RUST_LOG=keylime_agent=info";
+      };
+    };
+
+    systemd.mounts = [
+      {
+        description = "Secure mount for keylime-agent";
+        what = "tmpfs";
+        where = "${cfg.stateDir}/secure";
+        type = "tmpfs";
+        options = "mode=0700,size=1m,uid=${cfg.user},gid=${cfg.group}";
+      }
+    ];
+
+    users.users.keylime = {
+      description = "Keylime user";
+      group = "${cfg.group}";
+      isSystemUser = true;
+    };
+
+    users.groups.tss = {};
+  };
+}
+
diff --git a/nixos/modules/services/security/keylime.nix b/nixos/modules/services/security/keylime.nix
new file mode 100644
index 000000000000..a4d4af5d8aca
--- /dev/null
+++ b/nixos/modules/services/security/keylime.nix
@@ -0,0 +1,103 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.keylime;
+in
+{
+  options = {
+    services.keylime = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = lib.mdDoc "Whether to enable keylime services.";
+      };
+
+      registrar = {
+        enable = mkOption {
+          default = false;
+          type = types.bool;
+          description = lib.mdDoc "Whether to enable keylime-registrar service.";
+        };
+      };
+
+      verifier = {
+        enable = mkOption {
+          default = false;
+          type = types.bool;
+          description = lib.mdDoc "Whether to enable keylime-verifier service.";
+        };
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "keylime";
+        description = lib.mdDoc "User which runs keylime.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "keylime";
+        description = lib.mdDoc "Group which runs keylime.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      environment.etc."keylime/tenant.conf".source = "${pkgs.keylime}/etc/config/tenant.conf";
+
+      users.users.keylime = {
+        description = "Keylime user";
+        extraGroups = [ "${cfg.group}" ];
+        isSystemUser = true;
+      };
+
+      users.groups.${cfg.group} = {};
+    }
+
+    (mkIf cfg.registrar.enable {
+      environment.etc."keylime/registrar.conf".source = "${pkgs.keylime}/etc/config/registrar.conf";
+      environment.etc."keylime/logging.conf".source = "${pkgs.keylime}/etc/config/logging.conf";
+
+      systemd.services."keylime-registrar" = {
+        description = "Keylime registrar service";
+        after = [ "network.target" ];
+        wantedBy = [ "default.target" ];
+        serviceConfig = {
+          User = "${cfg.user}";
+          Group = "${cfg.group}";
+          Restart = "on-failure";
+          ExecStart = "${pkgs.keylime}/bin/keylime_registrar";
+          TimeoutSec= 60;
+          RestartSec= 120;
+        };
+      };
+    })
+
+    (mkIf cfg.verifier.enable {
+      environment.etc."keylime/verifier.conf".source = "${pkgs.keylime}/etc/config/verifier.conf";
+      environment.etc."keylime/ca.conf".source = "${pkgs.keylime}/etc/config/ca.conf";
+      environment.etc."keylime/logging.conf".source = "${pkgs.keylime}/etc/config/logging.conf";
+
+      systemd.services."keylime-verifier" = {
+        description = "Keylime verifier service";
+        after = [ "network.target" ];
+        before = [ "keylime-registrar.service" ];
+        wantedBy = [ "default.target" ];
+        unitConfig = {
+          StartLimitIntervalSec = 10;
+          StartLimitBurst = 5;
+        };
+
+        serviceConfig = {
+          User = "${cfg.user}";
+          Group = "${cfg.group}";
+          Restart = "on-failure";
+          ExecStart = "${pkgs.keylime}/bin/keylime_verifier";
+          TimeoutSec= 60;
+          RestartSec= 120;
+        };
+      };
+    })
+  ]);
+}
