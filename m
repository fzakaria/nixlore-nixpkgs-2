From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hercules-ci-agent: harden service and add user/group options
Date: Thu, 27 Jul 2023 19:04:11 +0000
Message-ID: <245774.patch.a441306b5c9e@nixpkgs.nixlore.dev>
In-Reply-To: <245774@nixpkgs.nixlore.dev>
References: <245774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245774/commits/a441306b5c9e5849285bb68ce6bdd3c88f5a03ed
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |   2 +
 .../hercules-ci-agent/default.nix             | 163 +++++++++++-------
 2 files changed, 102 insertions(+), 63 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 750ee6d157b3..19e61f9d67b0 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -144,6 +144,8 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `wrapHelm` now exposes `passthru.pluginsDir` which can be passed to `helmfile`. For convenience, a top-level package `helmfile-wrapped` has been added, which inherits `passthru.pluginsDir` from `kubernetes-helm-wrapped`. See [#217768](https://github.com/NixOS/nixpkgs/issues/217768) for details.
 
+- The module `services.hercules-ci-agent` has new options to configure the `user` and `group`.
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The `qemu-vm.nix` module by default now identifies block devices via
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
index ad26b5316dde..c6e70543e395 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
@@ -5,84 +5,131 @@
   Code that is shared with nix-darwin goes in common.nix.
 
 */
-
-{ pkgs, config, lib, ... }:
+{ config, lib, ... }:
 let
-  inherit (lib) mkIf mkDefault;
-
   cfg = config.services.hercules-ci-agent;
 
-  command = "${cfg.package}/bin/hercules-ci-agent --config ${cfg.tomlFile}";
+  command = "${lib.getExe cfg.package} --config ${cfg.tomlFile}";
   testCommand = "${command} --test-configuration";
-
 in
 {
   imports = [
     ./common.nix
-    (lib.mkRenamedOptionModule [ "services" "hercules-ci-agent" "user" ] [ "systemd" "services" "hercules-ci-agent" "serviceConfig" "User" ])
   ];
 
-  config = mkIf cfg.enable {
-    systemd.services.hercules-ci-agent = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-      path = [ config.nix.package ];
-      startLimitBurst = 30 * 1000000; # practically infinite
-      serviceConfig = {
-        User = "hercules-ci-agent";
-        ExecStart = command;
-        ExecStartPre = testCommand;
-        Restart = "on-failure";
-        RestartSec = 120;
-
-        # If a worker goes OOM, don't kill the main process. It needs to
-        # report the failure and it's unlikely to be part of the problem.
-        OOMPolicy = "continue";
-
-        # Work around excessive stack use by libstdc++ regex
-        # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86164
-        # A 256 MiB stack allows between 400 KiB and 1.5 MiB file to be matched by ".*".
-        LimitSTACK = 256 * 1024 * 1024;
-      };
+  options.services.hercules-ci-agent = {
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "hercules-ci-agent";
+      description = lib.mdDoc "User account under which hercules-ci-agent runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "hercules-ci-agent";
+      description = lib.mdDoc "Group account under which hercules-ci-agent runs.";
     };
+  };
 
-    # Changes in the secrets do not affect the unit in any way that would cause
-    # a restart, which is currently necessary to reload the secrets.
-    systemd.paths.hercules-ci-agent-restart-files = {
-      wantedBy = [ "hercules-ci-agent.service" ];
-      pathConfig = {
-        Unit = "hercules-ci-agent-restarter.service";
-        PathChanged = [ cfg.settings.clusterJoinTokenPath cfg.settings.binaryCachesPath ];
+  config = lib.mkIf cfg.enable {
+    users = {
+      users.${cfg.user} = {
+        inherit (cfg) group;
+        description = "Hercules CI Agent system user";
+        isSystemUser = true;
       };
+      groups.${cfg.group} = { };
     };
-    systemd.services.hercules-ci-agent-restarter = {
-      serviceConfig.Type = "oneshot";
-      script = ''
-        # Wait a bit, with the effect of bundling up file changes into a single
-        # run of this script and hopefully a single restart.
-        sleep 10
-        if systemctl is-active --quiet hercules-ci-agent.service; then
-          if ${testCommand}; then
-            systemctl restart hercules-ci-agent.service
+
+    systemd = {
+      tmpfiles.rules = [ "d ${cfg.settings.workDirectory} 0700 ${cfg.user} ${cfg.group} - -" ];
+
+      services.hercules-ci-agent = {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        startLimitBurst = 30 * 1000000; # practically infinite
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          ExecStart = command;
+          ExecStartPre = testCommand;
+          Restart = "on-failure";
+          RestartSec = 120;
+
+          # If a worker goes OOM, don't kill the main process. It needs to
+          # report the failure and it's unlikely to be part of the problem.
+          OOMPolicy = "continue";
+
+          # Work around excessive stack use by libstdc++ regex
+          # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=86164
+          # A 256 MiB stack allows between 400 KiB and 1.5 MiB file to be matched by ".*".
+          LimitSTACK = 256 * 1024 * 1024;
+
+          # Hardening.
+          CapabilityBoundingSet = "";
+          DeviceAllow = "";
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "full";
+          RemoveIPC = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
+          SystemCallArchitectures = "native";
+          UMask = "077";
+          WorkingDirectory = cfg.settings.workDirectory;
+        };
+      };
+
+      services.hercules-ci-agent-restarter = {
+        serviceConfig.Type = "oneshot";
+        script = ''
+          # Wait a bit, with the effect of bundling up file changes into a single
+          # run of this script and hopefully a single restart.
+          sleep 10
+          if systemctl is-active --quiet hercules-ci-agent.service; then
+            if ${testCommand}; then
+              systemctl restart hercules-ci-agent.service
+            else
+              echo 1>&2 "WARNING: Not restarting agent because config is not valid at this time."
+            fi
           else
-            echo 1>&2 "WARNING: Not restarting agent because config is not valid at this time."
+            echo 1>&2 "Not restarting hercules-ci-agent despite config file update, because it is not already active."
           fi
-        else
-          echo 1>&2 "Not restarting hercules-ci-agent despite config file update, because it is not already active."
-        fi
-      '';
+        '';
+      };
+
+      # Changes in the secrets do not affect the unit in any way that would cause
+      # a restart, which is currently necessary to reload the secrets.
+      paths.hercules-ci-agent-restart-files = {
+        wantedBy = [ "hercules-ci-agent.service" ];
+        pathConfig = {
+          Unit = "hercules-ci-agent-restarter.service";
+          PathChanged = [ cfg.settings.clusterJoinTokenPath cfg.settings.binaryCachesPath ];
+        };
+      };
     };
 
     # Trusted user allows simplified configuration and better performance
     # when operating in a cluster.
-    nix.settings.trusted-users = [ config.systemd.services.hercules-ci-agent.serviceConfig.User ];
+    nix.settings.trusted-users = [ cfg.user ];
     services.hercules-ci-agent = {
       settings = {
         nixUserIsTrusted = true;
         labels =
           let
-            mkIfNotNull = x: mkIf (x != null) x;
+            mkIfNotNull = x: lib.mkIf (x != null) x;
           in
           {
             nixos.configurationRevision = mkIfNotNull config.system.configurationRevision;
@@ -94,16 +141,6 @@ in
           };
       };
     };
-
-    users.users.hercules-ci-agent = {
-      home = cfg.settings.baseDirectory;
-      createHome = true;
-      group = "hercules-ci-agent";
-      description = "Hercules CI Agent system user";
-      isSystemUser = true;
-    };
-
-    users.groups.hercules-ci-agent = { };
   };
 
   meta.maintainers = [ lib.maintainers.roberth ];
