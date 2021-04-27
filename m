From: "Ashlynn Anderson" <aanderson@kato.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/self-deploy: init
Date: Tue, 27 Apr 2021 21:38:45 +0000
Message-ID: <120940.patch.a40674e7c082@nixpkgs.nixlore.dev>
In-Reply-To: <120940@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940/commits/a40674e7c082b896e0b726213d8f46d94f14e5f9
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `self-deploy` service to facilitate continuous deployment of NixOS
configuration from a git repository.
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/system/self-deploy.nix | 174 ++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 nixos/modules/services/system/self-deploy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a4f1ad5b470d..798e65bdb0c3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -876,6 +876,7 @@
   ./services/system/kerberos/default.nix
   ./services/system/nscd.nix
   ./services/system/saslauthd.nix
+  ./services/system/self-deploy.nix
   ./services/system/uptimed.nix
   ./services/torrent/deluge.nix
   ./services/torrent/flexget.nix
diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
new file mode 100644
index 000000000000..c88ca0ad8d80
--- /dev/null
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -0,0 +1,174 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.self-deploy;
+
+  workingDirectory = "/var/lib/self-deploy";
+  repositoryDirectory = "${workingDirectory}/repo";
+  outPath = "${workingDirectory}/system";
+
+  gitWithRepo = "git -C ${repositoryDirectory}";
+
+  renderNixArgs = args:
+    let
+      toArg = key: value:
+        if builtins.isString value
+        then " --argstr ${lib.escapeShellArg key} ${lib.escapeShellArg value}"
+        else " --arg ${lib.escapeShellArg key} ${lib.escapeShellArg (toString value)}";
+    in
+      lib.concatStrings (lib.mapAttrsToList toArg args);
+
+  isPathType = x: lib.strings.isCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
+
+in {
+  options.services.self-deploy = {
+    enable = lib.mkEnableOption "self-deploy";
+
+    nixFile = lib.mkOption {
+      type = lib.types.path;
+
+      default = "/default.nix";
+
+      description = ''
+      Path to nix file in repository. Leading '/' refers to root of
+      git repository.
+      '';
+    };
+
+    nixAttribute = lib.mkOption {
+      type = lib.types.str;
+
+      description = ''
+      Attribute of `nixFile` that builds the current system.
+      '';
+    };
+
+    nixArgs = lib.mkOption {
+      type = lib.types.attrs;
+
+      default = {};
+
+      description = ''
+      Arguments to `nix-build` passed as `--argstr` or `--arg` depending on
+      the type.
+      '';
+    };
+
+    switchCommand = lib.mkOption {
+      type = lib.types.enum [ "boot" "switch" "dry-activate" "test" ];
+
+      default = "switch";
+
+      description = ''
+      The `switch-to-configuration` subcommand used.
+      '';
+    };
+
+    repository = lib.mkOption {
+      type = with lib.types; oneOf [ path str ];
+
+      description = ''
+      The repository to fetch from. Must be properly formatted for git.
+
+      If this value is set to a path (must begin with `/`) then it's
+      assumed that the repository is local and the resulting service
+      won't wait for the network to be up.
+
+      If the repository will be fetched over SSH, you must add an
+      entry to `programs.ssh.knownHosts` for the SSH host for the fetch
+      to be successful.
+      '';
+    };
+
+    sshKeyFile = lib.mkOption {
+      type = with lib.types; nullOr path;
+
+      default = null;
+
+      description = ''
+      Path to SSH private key used to fetch private repositories over
+      SSH.
+      '';
+    };
+
+    branch = lib.mkOption {
+      type = lib.types.str;
+
+      default = "master";
+
+      description = ''
+      Branch to track
+
+      You can also specify a revision or tag, too, if you want to pin this
+      machine to a specific commit.
+      '';
+    };
+
+    startAt = lib.mkOption {
+      type = with lib.types; either str (listOf str);
+
+      default = "hourly";
+
+      description = ''
+      The schedule on which to run the `self-deploy` service. Format
+      specified by `systemd.time 7`.
+
+      This value can also be a list of `systemd.time 7` formatted
+      strings, in which case the service will be started on multiple
+      schedules.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.self-deploy = {
+      wantedBy = [ "multi-user.target" ];
+
+      requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];
+
+      environment.GIT_SSH_COMMAND = lib.mkIf (!(isNull cfg.sshKeyFile))
+        "${pkgs.openssh}/bin/ssh -i ${lib.escapeShellArg cfg.sshKeyFile}";
+
+      serviceConfig.X-RestartIfChanged = false;
+
+      path = with pkgs; [
+        git nix systemd
+      ];
+
+      script = ''
+      if [ ! -e ${workingDirectory} ]; then
+        mkdir --parents ${workingDirectory}
+      fi
+
+      if [ ! -e ${repositoryDirectory} ]; then
+        git clone ${lib.cli.toGNUCommandLineShell {} {
+          local = (isPathType cfg.repository);
+        }} ${lib.escapeShellArg cfg.repository} ${repositoryDirectory}
+      fi
+
+      # Ensure that if cfg.repository is changed, origin is updated
+      ${gitWithRepo} remote set-url origin ${lib.escapeShellArg cfg.repository}
+
+      ${gitWithRepo} fetch origin ${lib.escapeShellArg cfg.branch}
+
+      ${gitWithRepo} checkout FETCH_HEAD
+
+      nix-build${renderNixArgs cfg.nixArgs} ${lib.cli.toGNUCommandLineShell {} {
+        attr = cfg.nixAttribute;
+        out-link = outPath;
+      }} ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"}
+
+      ${lib.optionalString (cfg.switchCommand != "test")
+        "nix-env --profile /nix/var/nix/profiles/system --set ${outPath}"}
+
+      ${outPath}/bin/switch-to-configuration ${cfg.switchCommand}
+
+      ${lib.optionalString (cfg.switchCommand == "boot") "systemctl reboot"}
+
+      rm ${outPath}
+
+      ${gitWithRepo} gc --prune=all
+      '';
+    };
+  };
+}
