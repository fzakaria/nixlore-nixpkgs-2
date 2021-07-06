From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/services/security/vault-agent: init
Date: Tue, 06 Jul 2021 10:58:45 +0000
Message-ID: <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
In-Reply-To: <129426@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426/commits/6934a3f8d8d4601e76a7dbb17e74652db03fae7b
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |   8 +
 .../manual/release-notes/rl-2111.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/security/vault-agent.nix | 340 ++++++++++++++++++
 4 files changed, 351 insertions(+)
 create mode 100644 nixos/modules/services/security/vault-agent.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index a95b1dd66b96..3a0dbcb0799b 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -57,6 +57,14 @@
           <link xlink:href="options.html#opt-networking.ucarp.enable">networking.ucarp</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://www.vaultproject.io/docs/agent">vault-agent</link>,
+          a client daemon that handles auto-auth, caching, and
+          templating for Vault secrets. Available as
+          <link xlink:href="options.html#opt-services.security.vault-agent.enable">services.security.vault-agent</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           Users of flashrom should migrate to
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index be46591dfa16..468005a30e15 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -18,6 +18,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
 
+- [vault-agent](https://www.vaultproject.io/docs/agent), a client daemon that handles auto-auth, caching, and templating for Vault secrets. Available as [services.security.vault-agent](options.html#opt-services.security.vault-agent.enable).
+
 - Users of flashrom should migrate to [programs.flashrom.enable](options.html#opt-programs.flashrom.enable) and add themselves to the `flashrom` group to be able to access programmers supported by flashrom.
 
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 980e7027c98c..b7b86226b22d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -900,6 +900,7 @@
   ./services/security/torsocks.nix
   ./services/security/usbguard.nix
   ./services/security/vault.nix
+  ./services/security/vault-agent.nix
   ./services/security/vaultwarden/default.nix
   ./services/security/yubikey-agent.nix
   ./services/system/cloud-init.nix
diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
new file mode 100644
index 000000000000..d9c0f3a98261
--- /dev/null
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -0,0 +1,340 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.services.vault-agent;
+
+  configFile = pkgs.writeText "vault-agent.hcl" ''
+    auto_auth {
+      ${optionalString cfg.autoAuth.methods.appRole.enable ''
+      method "approle" {
+          config = {
+              role_id_file_path = "${cfg.autoAuth.methods.appRole.roleIdFile}"
+              secret_id_file_path = "${cfg.autoAuth.methods.appRole.secretIdFile}"
+              remove_secret_id_file_after_reading = false
+          }
+      }
+      ''}
+
+      ${optionalString cfg.autoAuth.sinks.file.enable ''
+      sink "file" {
+          config = {
+              path = "${cfg.autoAuth.sinks.file.path}"
+          }
+      }
+      ''}
+    }
+
+    ${optionalString cfg.cache.enable ''
+    cache {
+        use_auto_auth_token = ${toString cfg.cache.useAutoAuthToken}
+    }
+    ''}
+
+    vault {
+        address = "${cfg.address}"
+        ${if (cfg.caCertFile != null) then ''ca_cert = "${cfg.caCertFile}"'' else ''''}
+    }
+
+    ${concatStringsSep "\n" (forEach cfg.listeners (listener: ''
+    listener "${listener.type}" {
+        address = "${listener.address}"
+        ${if (listener.tlsCertFile != null && listener.tlsKeyFile != null) then ''
+        tls_cert_file = "${listener.tlsCertFile}"
+        tls_key_file = "${listener.tlsKeyFile}"
+        '' else ''
+        tls_disable = true
+        ''}
+    }
+    ''))}
+
+    ${concatStringsSep "\n" (forEach cfg.templates (template:
+    let sourceFile =
+        if template.sourceFile != null then template.sourceFile
+        else pkgs.writeText "template.ctmpl" template.sourceText;
+    in
+    ''
+      template {
+          source = "${sourceFile}"
+          destination = "${template.destFile}"
+
+          ${optionalString (template.createDestDirs == false) ''
+          create_dest_dirs = false
+          ''}
+
+          ${optionalString (template.command != null) ''
+          command = "${template.command}"
+          command_timeout = "${toString template.commandTimeout}s"
+          ''}
+
+          error_on_missing_key = true
+          perms = "${template.perms}"
+
+          ${optionalString template.backup ''
+          backup = true
+          ''}
+
+          ${optionalString (template.sandboxPath != null) ''
+          sandbox_path = "${template.sandboxPath}"
+          ''}
+      }
+      ''))}
+
+      ${cfg.extraConfig}
+  '';
+
+  listenerSubmodule = { ... }:
+    {
+      options = {
+        type = mkOption {
+          type = types.enum [ "tcp" "unix" ];
+          default = "tcp";
+          description = "Type of the listener to use";
+        };
+
+        address = mkOption {
+          type = types.str;
+          default = "127.0.0.1:8200";
+          description = "Address of the listener to listen to";
+        };
+
+        tlsKeyFile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = "Path to the TLS private key";
+        };
+
+        tlsCertFile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = "Path to the TLS certificate";
+        };
+      };
+    };
+
+  templateSubmodule = { ... }:
+    {
+      options = {
+        sourceFile = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = "The source template to use, as a file.";
+        };
+
+        sourceText = mkOption {
+          type = types.nullOr types.lines;
+          default = null;
+          description = "The source template to use.";
+        };
+
+        destFile = mkOption {
+          type = types.str;
+          description = "The destination path to render the template.";
+        };
+
+        createDestDirs = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Whether to create the destination directories automatically if they do not exist.";
+        };
+
+        command = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = "Optional command to run after the template is rendered.";
+        };
+
+        commandTimeout = mkOption {
+          type = types.int;
+          default = 30;
+          description = "Maximum amount of time to wait for the optional command, in seconds.";
+        };
+
+        perms = mkOption {
+          type = types.str;
+          default = "0600";
+          example = "0640";
+          description = "The permissions to render the file.";
+        };
+
+        backup = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Whether to back up the previously rendered template.";
+        };
+
+        sandboxPath = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = "Checks to ensure the path is within this path.";
+        };
+      };
+    };
+in
+rec {
+  options = {
+    services.vault-agent = {
+      enable = mkEnableOption "Vault agent";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.vault;
+        defaultText = "pkgs.vault";
+        description = "This option specifies the vault package to use.";
+      };
+
+      address = mkOption {
+        type = types.str;
+        default = "http://127.0.0.1:8200";
+        description = "Address of the Vault instance to connect to.";
+      };
+
+      caCertFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = "Path to the certificate authority to use to verify the Vault certificate.";
+      };
+
+      autoAuth = {
+        methods = {
+          appRole = {
+            enable = mkEnableOption "AppRole";
+
+            name = mkOption {
+              type = types.str;
+              description = "The name of the Role. Used for role pushing and response wrapping.";
+            };
+
+            roleIdFile = mkOption {
+              type = types.str;
+              default = "/var/lib/vault-agent/role-id";
+              description = "The path to the file containing the Role ID.";
+            };
+
+            secretIdFile = mkOption {
+              type = types.str;
+              default = "/var/lib/vault-agent/secret-id";
+              description = "The path to the file containing the Secret ID.";
+            };
+          };
+        };
+
+        sinks = {
+          file = {
+            enable = mkEnableOption "File";
+            path = mkOption {
+              type = types.str;
+              description = "The destination path for the File sink";
+            };
+          };
+        };
+      };
+
+      cache = {
+        enable = mkEnableOption "Cache";
+        useAutoAuthToken = mkOption {
+          type = types.either types.bool (types.enum [ "force" ]);
+          default = false;
+          description = "Whether to forward requests with the auto auth token";
+        };
+      };
+
+      listeners = mkOption {
+        type = types.listOf (types.submodule listenerSubmodule);
+        default = [ ];
+        description = "List of listeners for the agent to create";
+      };
+
+      templates = mkOption {
+        type = types.listOf (types.submodule templateSubmodule);
+        default = [ ];
+        description = "List of templates for the agent to create";
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Extra text appended to <filename>vault-agent.hcl</filename>.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users = {
+      users.vault-agent = {
+        name = "vault-agent";
+        group = "vault-agent";
+        isSystemUser = true;
+        description = "Vault agent user";
+        extraGroups = [ "keys" ];
+      };
+
+      groups.vault-agent = { };
+    };
+
+    systemd.services.vault-agent = {
+      description = "Vault agent daemon";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        User = "vault-agent";
+        Group = "vault-agent";
+        ExecStart = "${cfg.package}/bin/vault agent -config ${configFile}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+        KillSignal = "SIGINT";
+        TimeoutStopSec = "30s";
+        Restart = "always";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        DeviceAllow = "";
+        IPAddressDeny = [ "" ];
+        KeyringMode = "private";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        NotifyAccess = "none";
+        ProcSubset = "pid";
+        RemoveIPC = true;
+
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateNetwork = false;
+        PrivateTmp = true;
+        PrivateUsers = true;
+
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+
+        # requires the ipc and sync syscalls in order to not crash
+        SystemCallFilter = [
+            "@system-service"
+            "~@aio" "~@clock" "~@cpu-emulation" "~@chown" "~@debug" "~@keyring"
+            "~@memlock" "~@module" "~@mount" "~@raw-io" "~@reboot" "~@swap"
+            "~@privileged" "~@resources" "~@setuid" "~@timer"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+      };
+
+      unitConfig = {
+        StartLimitInterval = "60s";
+        StartLimitBurst = 3;
+      };
+    };
+  };
+}
