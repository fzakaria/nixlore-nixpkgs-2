From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] Init flake-auto-upgrade
Date: Sun, 30 Apr 2023 09:11:37 +0000
Message-ID: <229085.patch.d99ec98b0fdc@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/d99ec98b0fdced05b93cde55a897b7c7477d019d
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/tasks/flake-auto-upgrade.nix | 224 +++++++++++++++++++++
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/flake-auto-upgrade.nix         | 159 +++++++++++++++
 4 files changed, 385 insertions(+)
 create mode 100644 nixos/modules/tasks/flake-auto-upgrade.nix
 create mode 100644 nixos/tests/flake-auto-upgrade.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e84bbb6c6aab..62bc1753a3d3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1725,6 +1725,7 @@
   ./tasks/filesystems/vfat.nix
   ./tasks/filesystems/xfs.nix
   ./tasks/filesystems/zfs.nix
+  ./tasks/flake-auto-upgrade.nix
   ./tasks/lvm.nix
   ./tasks/network-interfaces-scripted.nix
   ./tasks/network-interfaces-systemd.nix
diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
new file mode 100644
index 000000000000..565be8d4ebea
--- /dev/null
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -0,0 +1,224 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.flakeAutoUpgrade;
+  nixCommand =
+    "${pkgs.nix}/bin/nix --extra-experimental-features 'nix-command flakes'";
+  mkBuilds = attrs:
+    if length attrs == 0 then
+      ""
+    else ''
+      if ! ${nixCommand} build .#${head attrs};
+      then
+        echo ${head attrs} >> fail.log
+        ${mkBuilds (tail attrs)}
+      fi
+    '';
+  knownHostsFile = pkgs.writeText "knownHostsFile" cfg.ssh.hostKey;
+
+in {
+  options = {
+
+    services.flakeAutoUpgrade = {
+
+      enable = mkEnableOption (mdDoc "Wether to update the flake");
+
+      remote = mkOption {
+        type = types.nullOr types.str;
+        description = "Remote to fetch from";
+      };
+
+      credentials = mkOption {
+        default = null;
+        description = "credentials to access the remote";
+        type = types.nullOr (types.submodule {
+          options = {
+            user = mkOption {
+              default = null;
+              type = types.nullOr types.str;
+              description = "User to authenticate with";
+            };
+            passwordFile = mkOption {
+              default = null;
+              type = types.nullOr types.path;
+              description =
+                "File which contains the password or access token to connect to the remote";
+            };
+          };
+        });
+      };
+      ssh = mkOption {
+        default = null;
+        description = "ssh option for ssh remote";
+        type = types.nullOr (types.submodule {
+          options = {
+            key = mkOption {
+              type = types.path;
+              description =
+                "path to ssh key with access to the remote repository";
+            };
+            hostKey = mkOption {
+              type = types.str;
+              description = "name of host and its public key for fingerprint";
+              example = pkgs.lib.concatStrings [
+                "snakeoil ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHA"
+                "yNTYAAABBBChdA2BmwcG49OrQN33f/sj+OHL5sJhwVl2Qim0vkUJQCry1zFpKTa"
+                "9ZcDMiWaEhoAR6FGoaGI04ff7CS+1yybQ="
+              ];
+            };
+          };
+        });
+      };
+      updateBranch = mkOption {
+        type = types.str;
+        description = "The branch which should be updated";
+      };
+      mainBranch = mkOption {
+        default = "main";
+        type = types.str;
+        description = "The branch which should be merged before update";
+      };
+      buildAttributes = mkOption {
+        type = types.listOf types.str;
+        description =
+          "Attributes to build. This will build until one of them succeeds";
+      };
+      updateScript = mkOption {
+        default = "${nixCommand} flake update --commit-lock-file";
+        type = types.str;
+        description = "Command to update the config";
+      };
+
+      postCommands = mkOption {
+        default = ''
+          oldmessage=$(${pkgs.git}/bin/git log -n1 --pretty=%B)
+          faillog=$(cat fail.log | ${pkgs.gawk}/bin/awk '{print $0 " failed"}')
+          ${pkgs.git}/bin/git commit --amend -m "$(echo $oldmessage; printf "\n\n"; echo $faillog)"
+        '';
+        type = types.str;
+        description = ''
+          Commands to be executed after the update
+          This can use fail.log, which stores a list of the failed `buildAttributes`, to see which builds failed
+        '';
+      };
+
+      dates = mkOption {
+        type = types.str;
+        default = "04:40";
+        example = "daily";
+        description = lib.mdDoc ''
+          How often or when upgrade occurs. For most desktop and server systems
+          a sufficient upgrade frequency is once a day.
+
+          The format is described in
+          {manpage}`systemd.time(7)`.
+        '';
+      };
+
+      randomizedDelaySec = mkOption {
+        default = "0";
+        type = types.str;
+        example = "45min";
+        description = lib.mdDoc ''
+          Add a randomized delay before each automatic upgrade.
+          The delay will be chosen between zero and this value.
+          This value must be a time span in the format specified by
+          {manpage}`systemd.time(7)`
+        '';
+      };
+
+      persistent = mkOption {
+        default = true;
+        type = types.bool;
+        example = false;
+        description = lib.mdDoc ''
+          Takes a boolean argument. If true, the time when the service
+          unit was last triggered is stored on disk. When the timer is
+          activated, the service unit is triggered immediately if it
+          would have been triggered at least once during the time when
+          the timer was inactive. Such triggering is nonetheless
+          subject to the delay imposed by RandomizedDelaySec=. This is
+          useful to catch up on missed runs of the service when the
+          system was powered down.
+        '';
+      };
+
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.flake-auto-upgrade = {
+      description = "Nix updater";
+      environment = mkMerge [
+        (mkIf (cfg.ssh != null) {
+          GIT_SSH_COMMAND =
+            "${pkgs.openssh}/bin/ssh -i $CREDENTIALS_DIRECTORY/sshKey -o GlobalKnownHostsFile=${knownHostsFile}";
+        })
+        (mkIf (cfg.credentials != null) {
+          GIT_ASKPASS = pkgs.writeShellScript "askpass" ''
+            case "$1" in
+                Username*)
+                  echo ${cfg.credentials.user}
+                  ;;
+                Password*)
+                  cat $CREDENTIALS_DIRECTORY/passwordFile
+                  ;;
+            esac
+          '';
+        })
+        { EMAIL = "<>"; }
+      ];
+      serviceConfig = mkMerge [
+        {
+          type = "oneshot";
+          CapabilityBoundingSet = "";
+          LockPersonality = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          PrivateDevices = true;
+          WorkingDirectory = "/var/lib/flake-auto-upgrade";
+          StateDirectory = "flake-auto-upgrade";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          DynamicUser = true;
+        }
+        (mkIf (cfg.credentials != null) {
+          LoadCredential = "passwordFile:${cfg.credentials.passwordFile}";
+        })
+        (mkIf (cfg.ssh != null) { LoadCredential = "sshKey:${cfg.ssh.key}"; })
+      ];
+      script = ''
+        if [ ! -d repo ]; then
+          ${pkgs.git}/bin/git clone ${cfg.remote} repo
+          cd repo || exit
+        else
+          cd repo || exit
+          ${pkgs.git}/bin/git fetch
+        fi
+        ${pkgs.git}/bin/git checkout ${cfg.updateBranch} || ${pkgs.git}/bin/git checkout -b ${cfg.updateBranch}
+        ${pkgs.git}/bin/git pull || true
+        ${pkgs.git}/bin/git merge origin/${cfg.mainBranch} || true
+        rm -f ./*.log
+        ${cfg.updateScript}
+        ${mkBuilds cfg.buildAttributes}
+        ${cfg.postCommands}
+        ${pkgs.git}/bin/git push || ${pkgs.git}/bin/git push --set-upstream origin ${cfg.updateBranch}
+      '';
+
+      startAt = cfg.dates;
+
+    };
+
+    systemd.timers.flake-auto-upgrade = {
+      timerConfig = {
+        RandomizedDelaySec = cfg.randomizedDelaySec;
+        Persistent = cfg.persistent;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0c5236143c37..9959e3a32369 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -347,6 +347,7 @@ in {
   firewall = handleTest ./firewall.nix { nftables = false; };
   firewall-nftables = handleTest ./firewall.nix { nftables = true; };
   fish = handleTest ./fish.nix {};
+  flake-auto-upgrade = handleTest ./flake-auto-upgrade.nix {};
   flannel = handleTestOn ["x86_64-linux"] ./flannel.nix {};
   flaresolverr = handleTest ./flaresolverr.nix {};
   flood = handleTest ./flood.nix {};
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
new file mode 100644
index 000000000000..b00fd4c5179b
--- /dev/null
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -0,0 +1,159 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+
+  let
+    inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+
+    aliceProjectName = "project";
+    alicePassword = "password";
+    aliceUsername = "alice";
+    repohome = "/var/www/git/";
+    nixOverlay = (_: prev: {
+      # we have to override nix because we can't build
+      # anything without a substituter for bootstrapping
+      nix = (pkgs.writeShellScriptBin "nix" ''
+        case $@ in
+          *\ flake\ *)
+            echo "newline" >> ./fakeFlake
+            ${pkgs.git}/bin/git add ./fakeFlake
+            ${pkgs.git}/bin/git commit -m "Add fake flake"
+            ;;
+          *\ build\ *attr1*)
+            if [ ! -f failFile ]
+            then
+               touch ./result1
+               exit 0
+            else
+               exit 1
+            fi
+            ;;
+          *\ build\ *attr2*)
+            touch ./result2
+            ;;
+        esac
+      '').overrideAttrs (_: { version = "2.2"; });
+
+    });
+  in {
+    name = "flake-auto-upgrade";
+    meta = with pkgs.lib.maintainers; { maintainers = [ StillerHarpo ]; };
+
+    nodes = {
+      builderHttp = { ... }: {
+        services.flakeAutoUpgrade = {
+          enable = true;
+          remote = "http://gitweb";
+          credentials = {
+            user = aliceUsername;
+            passwordFile = pkgs.writeText "password" alicePassword;
+          };
+          updateBranch = "update";
+          buildAttributes = [ "attr1" "attr2" ];
+        };
+        nixpkgs.overlays = [ nixOverlay ];
+      };
+      builderSsh = { ... }: {
+        services.flakeAutoUpgrade = {
+          enable = true;
+          remote = "root@gitweb:${repohome}";
+          ssh = {
+            hostKey = "gitweb " + snakeOilPublicKey;
+            key = snakeOilPrivateKey;
+          };
+          updateBranch = "update";
+          buildAttributes = [ "attr1" "attr2" ];
+        };
+        nixpkgs.overlays = [ nixOverlay ];
+      };
+      gitweb = { ... }:
+
+        {
+          services.lighttpd = {
+            enable = true;
+            enableModules = [
+              "mod_auth"
+              "mod_authn_file"
+              "mod_setenv"
+              "mod_cgi"
+              "mod_alias"
+            ];
+
+            extraConfig = ''
+              auth.backend = "plain"
+              auth.backend.plain.userfile = "${
+                pkgs.writeText "userfile" (aliceUsername + ":" + alicePassword)
+              }"
+
+              # this must be set to require auth under this domain.
+              auth.require = ( "" => ("method" => "basic", "realm" => "example", "require" => "valid-user") )
+
+              alias.url = ( "" => "${pkgs.git}/libexec/git-core/git-http-backend" )
+              setenv.set-environment = ( "GIT_PROJECT_ROOT" => "${repohome}" )
+              cgi.assign = ( "" => "" )
+              setenv.set-environment += ( "GIT_HTTP_EXPORT_ALL" => "" )
+            '';
+          };
+          networking.firewall.allowedTCPPorts = [ 80 ];
+
+          environment.systemPackages = [ pkgs.git ];
+
+          services.openssh = {
+            enable = true;
+            hostKeys = [{
+              type = "ecdsa";
+              path = "/etc/ssh/ssh_host_ecdsa_key";
+            }];
+          };
+          users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
+          # make ssh key gen deterministic
+          systemd.services.sshd.preStart = lib.mkForce ''
+            mkdir -m 0755 -p /etc/ssh
+            cp "${snakeOilPrivateKey}" /etc/ssh/ssh_host_ecdsa_key
+            chmod 600 /etc/ssh/ssh_host_ecdsa_key
+            echo "${snakeOilPublicKey}" > /etc/ssh/ssh_host_ecdsa_key.pub
+            chmod 644 /etc/ssh/ssh_host_ecdsa_key.pub
+          '';
+
+        };
+    };
+    testScript = { nodes, ... }:
+      let
+
+      in ''
+        start_all()
+        gitweb.wait_for_unit("lighttpd.service")
+        gitweb.succeed("${pkgs.git}/bin/git init --bare ${repohome}")
+        gitweb.succeed("${pkgs.git}/bin/git clone ${repohome}")
+        # set the main branch
+        gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git checkout -b main")
+        # we can only bush a branch if it contains a commit
+        gitweb.succeed("touch ./git/file")
+        gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git add git/file")
+        gitweb.succeed("${pkgs.git}/bin/git config --global user.email \"<>\"")
+        gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git commit -m \"Initial commit\"")
+        gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git push --set-upstream origin main")
+        builderSsh.fail("stat /var/lib/flake-auto-upgrade/fakeFlake")
+        builderSsh.systemctl("start flake-auto-upgrade")
+        # flake is added
+        builderSsh.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        # attr1 is build
+        builderSsh.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
+        # change own for lighttpd
+        gitweb.succeed("chown lighttpd:lighttpd -R ${repohome}")
+        builderHttp.systemctl("start flake-auto-upgrade")
+        # flake is changed again
+        builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        assert "2 /var/lib/flake-auto-upgrade/repo/fakeFlake" in builderHttp.succeed("wc -l /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        # attr1 is build
+        builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
+        builderHttp.succeed("touch /var/lib/flake-auto-upgrade/repo/failFile")
+        builderHttp.systemctl("start flake-auto-upgrade")
+        # attr2 is build
+        builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result2")
+        # flake is changed again
+        assert "3 /var/lib/flake-auto-upgrade/repo/fakeFlake" in builderHttp.succeed("wc -l /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        # Build failure is recorded in the commit message
+        gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git fetch")
+        gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git checkout update")
+        assert "attr1 failed" in gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git log")
+      '';
+  })
