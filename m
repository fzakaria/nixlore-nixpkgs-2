From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] Allow to configure multible sercvices
Date: Sun, 30 Apr 2023 09:11:42 +0000
Message-ID: <229085.patch.0146eb954f43@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/0146eb954f434802cc513cbe2e8cfb84b45a237c
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 316 +++++++++++----------
 nixos/tests/flake-auto-upgrade.nix         |  66 ++---
 2 files changed, 196 insertions(+), 186 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 7722c6bec296..1b85dacf2f7b 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -3,7 +3,6 @@
 with lib;
 
 let
-  cfg = config.services.flakeAutoUpgrade;
   nixCommand =
     "${pkgs.nix}/bin/nix --extra-experimental-features 'nix-command flakes'";
   mkBuilds = attrs:
@@ -16,153 +15,14 @@ let
         ${mkBuilds (tail attrs)}
       fi
     '';
-  knownHostsFile = pkgs.writeText "knownHostsFile" cfg.ssh.hostKey;
-
-in {
-  options = {
-
-    services.flakeAutoUpgrade = {
-
-      enable = mkEnableOption (mdDoc "Wether to update the flake");
-
-      remote = mkOption {
-        type = types.nullOr types.str;
-        description = lib.mdDoc "Remote to fetch from";
-      };
-
-      credentials = mkOption {
-        default = null;
-        description = lib.mdDoc "credentials to access the remote";
-        type = types.nullOr (types.submodule {
-          options = {
-            user = mkOption {
-              default = null;
-              type = types.nullOr types.str;
-              description = lib.mdDoc "User to authenticate with";
-            };
-            passwordFile = mkOption {
-              default = null;
-              type = types.nullOr types.path;
-              description = lib.mdDoc
-                "File which contains the password or access token to connect to the remote";
-            };
-          };
-        });
-      };
-      ssh = mkOption {
-        default = null;
-        description = lib.mdDoc "ssh option for ssh remote";
-        type = types.nullOr (types.submodule {
-          options = {
-            key = mkOption {
-              type = types.path;
-              description = lib.mdDoc
-                "path to ssh key with access to the remote repository";
-            };
-            hostKey = mkOption {
-              type = types.str;
-              description =
-                lib.mdDoc "name of host and its public key for fingerprint";
-            };
-          };
-        });
-      };
-      updateBranch = mkOption {
-        type = types.str;
-        description = lib.mdDoc "The branch which should be updated";
-      };
-      mainBranch = mkOption {
-        default = "main";
-        type = types.str;
-        description =
-          lib.mdDoc "The branch which should be merged before update";
-      };
-      buildAttributes = mkOption {
-        type = types.listOf types.str;
-        description = lib.mdDoc
-          "Attributes to build. This will build until one of them succeeds";
-      };
-      updateFlake = mkOption {
-        default = true;
-        type = types.bool;
-        description = lib.mdDoc "Wether to update the flake before building";
-      };
-
-      updateScript = mkOption {
-        default = "";
-        type = types.str;
-        description = lib.mdDoc "Command to update the config";
-      };
-
-      failLogInCommitMsg = mkOption {
-        default = false;
-        type = types.bool;
-        description = lib.mdDoc ''
-          Wether to append a list of the failed `buildAttributes` to the commit message
-        '';
-      };
-
-      postCommands = mkOption {
-        default = "";
-        type = types.str;
-        description = lib.mdDoc ''
-          Commands to be executed after the update
-          This can use fail.log, which stores a list of the failed `buildAttributes`, to see which builds failed
-        '';
-      };
-
-      dates = mkOption {
-        type = types.str;
-        default = "04:40";
-        example = "daily";
-        description = lib.mdDoc ''
-          How often or when upgrade occurs. For most desktop and server systems
-          a sufficient upgrade frequency is once a day.
-
-          The format is described in
-          {manpage}`systemd.time(7)`.
-        '';
-      };
-
-      randomizedDelaySec = mkOption {
-        default = "0";
-        type = types.str;
-        example = "45min";
-        description = lib.mdDoc ''
-          Add a randomized delay before each automatic upgrade.
-          The delay will be chosen between zero and this value.
-          This value must be a time span in the format specified by
-          {manpage}`systemd.time(7)`
-        '';
-      };
-
-      persistent = mkOption {
-        default = true;
-        type = types.bool;
-        example = false;
-        description = lib.mdDoc ''
-          Takes a boolean argument. If true, the time when the service
-          unit was last triggered is stored on disk. When the timer is
-          activated, the service unit is triggered immediately if it
-          would have been triggered at least once during the time when
-          the timer was inactive. Such triggering is nonetheless
-          subject to the delay imposed by RandomizedDelaySec=. This is
-          useful to catch up on missed runs of the service when the
-          system was powered down.
-        '';
-      };
-
-    };
-  };
-
-  config = mkIf cfg.enable {
-
-    systemd.services.flake-auto-upgrade = {
+  mkServices = name: cfg:
+    nameValuePair name {
       description = "Nix updater";
       environment = mkMerge [
         (mkIf (cfg.ssh != null) {
-          GIT_SSH_COMMAND =
-            "${pkgs.openssh}/bin/ssh -i $CREDENTIALS_DIRECTORY/sshKey -o GlobalKnownHostsFile=${knownHostsFile}";
+          GIT_SSH_COMMAND = let
+            knownHostsFile = pkgs.writeText "knownHostsFile" cfg.ssh.hostKey;
+          in "${pkgs.openssh}/bin/ssh -i $CREDENTIALS_DIRECTORY/sshKey -o GlobalKnownHostsFile=${knownHostsFile}";
         })
         (mkIf (cfg.credentials != null) {
           GIT_ASKPASS = pkgs.writeShellScript "askpass" ''
@@ -188,8 +48,8 @@ in {
           ProtectKernelModules = true;
           ProtectKernelTunables = true;
           PrivateDevices = true;
-          WorkingDirectory = "/var/lib/flake-auto-upgrade";
-          StateDirectory = "flake-auto-upgrade";
+          WorkingDirectory = "/var/lib/${name}";
+          StateDirectory = name;
           RestrictNamespaces = true;
           RestrictRealtime = true;
           DynamicUser = true;
@@ -229,16 +89,170 @@ in {
         ${cfg.postCommands}
         ${pkgs.git}/bin/git push || ${pkgs.git}/bin/git push --set-upstream origin ${cfg.updateBranch}
       '';
-
       startAt = cfg.dates;
-
     };
-
-    systemd.timers.flake-auto-upgrade = {
+  mkTimers = name: cfg:
+    nameValuePair name {
       timerConfig = {
         RandomizedDelaySec = cfg.randomizedDelaySec;
         Persistent = cfg.persistent;
       };
     };
+in {
+  options = {
+
+    services.flakeAutoUpgrade = mkOption {
+
+      description = (mdDoc ''
+        This add an systemd service NAME,
+        which automatically updates an flake and builds it
+      '');
+      default = { };
+      type = types.attrsOf (types.submodule (
+
+        { ... }: {
+          options = {
+            remote = mkOption {
+              type = types.nullOr types.str;
+              description = lib.mdDoc "Remote to fetch from";
+            };
+
+            credentials = mkOption {
+              default = null;
+              description = lib.mdDoc "credentials to access the remote";
+              type = types.nullOr (types.submodule {
+                options = {
+                  user = mkOption {
+                    default = null;
+                    type = types.nullOr types.str;
+                    description = lib.mdDoc "User to authenticate with";
+                  };
+                  passwordFile = mkOption {
+                    default = null;
+                    type = types.nullOr types.path;
+                    description = lib.mdDoc
+                      "File which contains the password or access token to connect to the remote";
+                  };
+                };
+              });
+            };
+            ssh = mkOption {
+              default = null;
+              description = lib.mdDoc "ssh option for ssh remote";
+              type = types.nullOr (types.submodule {
+                options = {
+                  key = mkOption {
+                    type = types.path;
+                    description = lib.mdDoc
+                      "path to ssh key with access to the remote repository";
+                  };
+                  hostKey = mkOption {
+                    type = types.str;
+                    description = lib.mdDoc
+                      "name of host and its public key for fingerprint";
+                  };
+                };
+              });
+            };
+            updateBranch = mkOption {
+              type = types.str;
+              description = lib.mdDoc "The branch which should be updated";
+            };
+            mainBranch = mkOption {
+              default = "main";
+              type = types.str;
+              description =
+                lib.mdDoc "The branch which should be merged before update";
+            };
+            buildAttributes = mkOption {
+              type = types.listOf types.str;
+              description = lib.mdDoc
+                "Attributes to build. This will build until one of them succeeds";
+            };
+            updateFlake = mkOption {
+              default = true;
+              type = types.bool;
+              description =
+                lib.mdDoc "Wether to update the flake before building";
+            };
+
+            updateScript = mkOption {
+              default = "";
+              type = types.str;
+              description = lib.mdDoc "Command to update the config";
+            };
+
+            failLogInCommitMsg = mkOption {
+              default = false;
+              type = types.bool;
+              description = lib.mdDoc ''
+                Wether to append a list of the failed `buildAttributes` to the commit message
+              '';
+            };
+
+            postCommands = mkOption {
+              default = "";
+              type = types.str;
+              description = lib.mdDoc ''
+                Commands to be executed after the update
+                This can use fail.log, which stores a list of the failed `buildAttributes`, to see which builds failed
+              '';
+            };
+
+            dates = mkOption {
+              type = types.str;
+              default = "04:40";
+              example = "daily";
+              description = lib.mdDoc ''
+                How often or when upgrade occurs. For most desktop and server systems
+                a sufficient upgrade frequency is once a day.
+
+                The format is described in
+                {manpage}`systemd.time(7)`.
+              '';
+            };
+
+            randomizedDelaySec = mkOption {
+              default = "0";
+              type = types.str;
+              example = "45min";
+              description = lib.mdDoc ''
+                Add a randomized delay before each automatic upgrade.
+                The delay will be chosen between zero and this value.
+                This value must be a time span in the format specified by
+                {manpage}`systemd.time(7)`
+              '';
+            };
+
+            persistent = mkOption {
+              default = true;
+              type = types.bool;
+              example = false;
+              description = lib.mdDoc ''
+                Takes a boolean argument. If true, the time when the service
+                unit was last triggered is stored on disk. When the timer is
+                activated, the service unit is triggered immediately if it
+                would have been triggered at least once during the time when
+                the timer was inactive. Such triggering is nonetheless
+                subject to the delay imposed by RandomizedDelaySec=. This is
+                useful to catch up on missed runs of the service when the
+                system was powered down.
+              '';
+            };
+          };
+        }));
+    };
+  };
+
+  config = mkIf (config.services.flakeAutoUpgrade != { }) {
+
+    systemd = let
+      cfgs =
+        mapAttrs' (name: cfg: nameValuePair "flake-auto-upgrade-${name}" cfg)
+        config.services.flakeAutoUpgrade;
+    in {
+      services = mapAttrs' mkServices cfgs;
+      timers = mapAttrs' mkTimers cfgs;
+    };
   };
 }
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index 97a4506e92ff..3c4e77fbc59b 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -38,30 +38,27 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
     meta = with pkgs.lib.maintainers; { maintainers = [ StillerHarpo ]; };
 
     nodes = {
-      builderHttp = { ... }: {
+      builder = { ... }: {
         services.flakeAutoUpgrade = {
-          enable = true;
-          remote = "http://gitweb";
-          credentials = {
-            user = aliceUsername;
-            passwordFile = pkgs.writeText "password" alicePassword;
+          http = {
+            remote = "http://gitweb";
+            credentials = {
+              user = aliceUsername;
+              passwordFile = pkgs.writeText "password" alicePassword;
+            };
+            updateBranch = "update";
+            buildAttributes = [ "attr1" "attr2" ];
+            failLogInCommitMsg = true;
           };
-          updateBranch = "update";
-          buildAttributes = [ "attr1" "attr2" ];
-          failLogInCommitMsg = true;
-        };
-        nixpkgs.overlays = [ nixOverlay ];
-      };
-      builderSsh = { ... }: {
-        services.flakeAutoUpgrade = {
-          enable = true;
-          remote = "root@gitweb:${repohome}";
           ssh = {
-            hostKey = "gitweb " + snakeOilPublicKey;
-            key = snakeOilPrivateKey;
+            remote = "root@gitweb:${repohome}";
+            ssh = {
+              hostKey = "gitweb " + snakeOilPublicKey;
+              key = snakeOilPrivateKey;
+            };
+            updateBranch = "update";
+            buildAttributes = [ "attr1" "attr2" ];
           };
-          updateBranch = "update";
-          buildAttributes = [ "attr1" "attr2" ];
         };
         nixpkgs.overlays = [ nixOverlay ];
       };
@@ -134,29 +131,28 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git push --set-upstream origin main")
         gitweb.wait_for_open_port(22)
         gitweb.wait_for_open_port(80)
-        builderSsh.wait_for_unit("multi-user.target")
-        builderSsh.fail("stat /var/lib/flake-auto-upgrade/fakeFlake")
-        builderSsh.systemctl("start flake-auto-upgrade")
+        builder.wait_for_unit("multi-user.target")
+        builder.fail("stat /var/lib/flake-auto-upgrade-ssh/fakeFlake")
+        builder.systemctl("start flake-auto-upgrade-ssh")
         # flake is added
-        builderSsh.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/fakeFlake")
         # attr1 is build
-        builderSsh.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/result1")
         # change own for lighttpd
         gitweb.succeed("chown lighttpd:lighttpd -R ${repohome}")
-        builderHttp.wait_for_unit("multi-user.target")
-        builderHttp.systemctl("start flake-auto-upgrade")
+        builder.systemctl("start flake-auto-upgrade-http")
         # flake is changed again
-        builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/fakeFlake")
-        assert "2 /var/lib/flake-auto-upgrade/repo/fakeFlake" in builderHttp.wait_until_succeeds("wc -l /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
+        assert "2 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.wait_until_succeeds("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
         # attr1 is build
-        builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result1")
-        builderHttp.succeed("touch /var/lib/flake-auto-upgrade/repo/failFile")
-        builderHttp.sleep(1)
-        builderHttp.systemctl("start flake-auto-upgrade")
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result1")
+        builder.succeed("touch /var/lib/flake-auto-upgrade-http/repo/failFile")
+        builder.sleep(1)
+        builder.systemctl("start flake-auto-upgrade-http")
         # attr2 is build
-        builderHttp.wait_until_succeeds("stat /var/lib/flake-auto-upgrade/repo/result2")
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result2")
         # flake is changed again
-        assert "3 /var/lib/flake-auto-upgrade/repo/fakeFlake" in builderHttp.succeed("wc -l /var/lib/flake-auto-upgrade/repo/fakeFlake")
+        assert "3 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.succeed("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
         # Build failure is recorded in the commit message
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git fetch")
         gitweb.succeed("${pkgs.git}/bin/git --git-dir ./git/.git checkout update")
