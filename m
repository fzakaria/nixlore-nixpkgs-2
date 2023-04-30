From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] Format files
Date: Sun, 30 Apr 2023 09:11:56 +0000
Message-ID: <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/fbb32d1e3e946574d7f8e45b81d86c9aa0136ae4
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 391 +++++++++++----------
 nixos/tests/flake-auto-upgrade.nix         | 283 ++++++++-------
 2 files changed, 362 insertions(+), 312 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index a652e2d75976..2f016002c26e 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -1,32 +1,51 @@
-{ config, lib, pkgs, ... }:
-
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
-  inherit (lib) mkIf mkMerge nameValuePair optionalString types mkOption mapAttrs' getExe;
-  nixCommand =
-    "${getExe pkgs.nix} --extra-experimental-features 'nix-command flakes'";
+  inherit (lib)
+    mkIf
+    mkMerge
+    nameValuePair
+    optionalString
+    types
+    mkOption
+    mapAttrs'
+    getExe
+    ;
+  nixCommand = "${getExe pkgs.nix} --extra-experimental-features 'nix-command flakes'";
   mkBuilds = attrs: lib.concatMapStrings mkBuild attrs;
-  mkBuild = attr:
-    if builtins.typeOf attr == "string" then ''
-      if ! ${nixCommand} build .#${attr};
-      then
-        echo ${attr} >> fail.log
-      fi
-    '' else ''
-      if ! ${nixCommand} build .#${attr.attr};
-      then
-        echo ${attr.attr} >> fail.log
-        ${mkBuilds attr.onFail}
-      fi
-    '';
-  mkServices = name: cfg:
+  mkBuild =
+    attr:
+    if builtins.typeOf attr == "string" then
+      ''
+        if ! ${nixCommand} build .#${attr};
+        then
+          echo ${attr} >> fail.log
+        fi
+      ''
+    else
+      ''
+        if ! ${nixCommand} build .#${attr.attr};
+        then
+          echo ${attr.attr} >> fail.log
+          ${mkBuilds attr.onFail}
+        fi
+      '';
+  mkServices =
+    name: cfg:
     nameValuePair name {
       description = "Nix updater";
       environment = mkMerge [
         (mkIf (cfg.ssh != null) {
-          GIT_SSH_COMMAND = let
-            knownHostsFile = pkgs.writeText "knownHostsFile" cfg.ssh.hostKey;
-          in "${getExe pkgs.openssh} -i $CREDENTIALS_DIRECTORY/sshKey -o GlobalKnownHostsFile=${knownHostsFile}";
+          GIT_SSH_COMMAND =
+            let
+              knownHostsFile = pkgs.writeText "knownHostsFile" cfg.ssh.hostKey;
+            in
+            "${getExe pkgs.openssh} -i $CREDENTIALS_DIRECTORY/sshKey -o GlobalKnownHostsFile=${knownHostsFile}";
         })
         (mkIf (cfg.credentials != null) {
           GIT_ASKPASS = pkgs.writeShellScript "askpass" ''
@@ -105,193 +124,205 @@ let
       '';
       startAt = cfg.dates;
     };
-  mkTimers = name: cfg:
+  mkTimers =
+    name: cfg:
     nameValuePair name {
       timerConfig = {
         RandomizedDelaySec = cfg.randomizedDelaySec;
         Persistent = cfg.persistent;
       };
     };
-in {
+in
+{
   options = {
 
     services.flakeAutoUpgrade = mkOption {
 
       description = ''
-         Adding a systemd timer to automatically update a flake
-         from a given branch on a given remote and build it.
-         After the build the updated flake will be pushed to a given
-         branch of the remote.
+        Adding a systemd timer to automatically update a flake
+        from a given branch on a given remote and build it.
+        After the build the updated flake will be pushed to a given
+        branch of the remote.
       '';
       default = { };
-      type = types.attrsOf (types.submodule (
+      type = types.attrsOf (
+        types.submodule (
 
-        { ... }: {
-          options = {
-            remote = mkOption {
-              type = types.nullOr types.str;
-              description = "Remote to fetch from";
-            };
+          { ... }:
+          {
+            options = {
+              remote = mkOption {
+                type = types.nullOr types.str;
+                description = "Remote to fetch from";
+              };
 
-            credentials = mkOption {
-              default = null;
-              description = "credentials to access the remote";
-              type = types.nullOr (types.submodule {
-                options = {
-                  user = mkOption {
-                    default = null;
-                    type = types.nullOr types.str;
-                    description = "User to authenticate with";
-                  };
-                  passwordFile = mkOption {
-                    default = null;
-                    type = types.nullOr types.path;
-                    description =
-                      "File which contains the password or access token to connect to the remote";
-                  };
-                };
-              });
-            };
-            ssh = mkOption {
-              default = null;
-              description = "ssh option for ssh remote";
-              type = types.nullOr (types.submodule {
-                options = {
-                  key = mkOption {
-                    type = types.path;
-                    description =
-                      "path to ssh key with access to the remote repository";
-                  };
-                  hostKey = mkOption {
-                    type = types.str;
-                    description =
-                      "name of host and its public key for fingerprint";
-                  };
-                };
-              });
-            };
-            gitCryptKeyFile = mkOption {
-              default = null;
-              type = types.nullOr types.path;
-              description = "Path of git-crypt key for decryption";
-            };
-            updateBranch = mkOption {
-              type = types.str;
-              description = "The branch which should be updated";
-            };
-            mainBranch = mkOption {
-              default = "main";
-              type = types.str;
-              description =
-                "The branch which should be merged before update";
-            };
-            buildAttributes = mkOption {
-              type = with types;
-                listOf (oneOf [
-                  str
-                  (submodule (let
-                    attrWithFallback = {
-                      options = {
-                        attr = mkOption {
-                          type = str;
-                          description = "Attribute to build";
-                        };
-                        onFail = mkOption {
-                          type =
-                            listOf (oneOf [ str (submodule attrWithFallback) ]);
-                          description =
-                            "Attributes to build if attr failed";
-                        };
+              credentials = mkOption {
+                default = null;
+                description = "credentials to access the remote";
+                type = types.nullOr (
+                  types.submodule {
+                    options = {
+                      user = mkOption {
+                        default = null;
+                        type = types.nullOr types.str;
+                        description = "User to authenticate with";
+                      };
+                      passwordFile = mkOption {
+                        default = null;
+                        type = types.nullOr types.path;
+                        description = "File which contains the password or access token to connect to the remote";
                       };
                     };
-                  in attrWithFallback))
-                ]);
-              description = "Attributes to build.";
-            };
-            updateFlake = mkOption {
-              default = true;
-              type = types.bool;
-              description =
-                "Wether to update the flake before building";
-            };
+                  }
+                );
+              };
+              ssh = mkOption {
+                default = null;
+                description = "ssh option for ssh remote";
+                type = types.nullOr (
+                  types.submodule {
+                    options = {
+                      key = mkOption {
+                        type = types.path;
+                        description = "path to ssh key with access to the remote repository";
+                      };
+                      hostKey = mkOption {
+                        type = types.str;
+                        description = "name of host and its public key for fingerprint";
+                      };
+                    };
+                  }
+                );
+              };
+              gitCryptKeyFile = mkOption {
+                default = null;
+                type = types.nullOr types.path;
+                description = "Path of git-crypt key for decryption";
+              };
+              updateBranch = mkOption {
+                type = types.str;
+                description = "The branch which should be updated";
+              };
+              mainBranch = mkOption {
+                default = "main";
+                type = types.str;
+                description = "The branch which should be merged before update";
+              };
+              buildAttributes = mkOption {
+                type =
+                  with types;
+                  listOf (oneOf [
+                    str
+                    (submodule (
+                      let
+                        attrWithFallback = {
+                          options = {
+                            attr = mkOption {
+                              type = str;
+                              description = "Attribute to build";
+                            };
+                            onFail = mkOption {
+                              type = listOf (oneOf [
+                                str
+                                (submodule attrWithFallback)
+                              ]);
+                              description = "Attributes to build if attr failed";
+                            };
+                          };
+                        };
+                      in
+                      attrWithFallback
+                    ))
+                  ]);
+                description = "Attributes to build.";
+              };
+              updateFlake = mkOption {
+                default = true;
+                type = types.bool;
+                description = "Wether to update the flake before building";
+              };
 
-            updateScript = mkOption {
-              default = "";
-              type = types.str;
-              description = "Command to update the config";
-            };
+              updateScript = mkOption {
+                default = "";
+                type = types.str;
+                description = "Command to update the config";
+              };
 
-            failLogInCommitMsg = mkOption {
-              default = false;
-              type = types.bool;
-              description = ''
-                Wether to append a list of the failed `buildAttributes` to the commit message
-              '';
-            };
+              failLogInCommitMsg = mkOption {
+                default = false;
+                type = types.bool;
+                description = ''
+                  Wether to append a list of the failed `buildAttributes` to the commit message
+                '';
+              };
 
-            postCommands = mkOption {
-              default = "";
-              type = types.str;
-              description = ''
-                Commands to be executed after the update
-                This can use fail.log, which stores a list of the failed `buildAttributes`, to see which builds failed
-              '';
-            };
+              postCommands = mkOption {
+                default = "";
+                type = types.str;
+                description = ''
+                  Commands to be executed after the update
+                  This can use fail.log, which stores a list of the failed `buildAttributes`, to see which builds failed
+                '';
+              };
 
-            dates = mkOption {
-              type = types.str;
-              default = "04:40";
-              example = "daily";
-              description = ''
-                How often or when upgrade occurs. For most desktop and server systems
-                a sufficient upgrade frequency is once a day.
+              dates = mkOption {
+                type = types.str;
+                default = "04:40";
+                example = "daily";
+                description = ''
+                  How often or when upgrade occurs. For most desktop and server systems
+                  a sufficient upgrade frequency is once a day.
 
-                The format is described in
-                {manpage}`systemd.time(7)`.
-              '';
-            };
+                  The format is described in
+                  {manpage}`systemd.time(7)`.
+                '';
+              };
 
-            randomizedDelaySec = mkOption {
-              default = "0";
-              type = types.str;
-              example = "45min";
-              description = ''
-                Add a randomized delay before each automatic upgrade.
-                The delay will be chosen between zero and this value.
-                This value must be a time span in the format specified by
-                {manpage}`systemd.time(7)`
-              '';
-            };
+              randomizedDelaySec = mkOption {
+                default = "0";
+                type = types.str;
+                example = "45min";
+                description = ''
+                  Add a randomized delay before each automatic upgrade.
+                  The delay will be chosen between zero and this value.
+                  This value must be a time span in the format specified by
+                  {manpage}`systemd.time(7)`
+                '';
+              };
 
-            persistent = mkOption {
-              default = false;
-              type = types.bool;
-              example = true;
-              description = ''
-                Takes a boolean argument. If true, the time when the service
-                unit was last triggered is stored on disk. When the timer is
-                activated, the service unit is triggered immediately if it
-                would have been triggered at least once during the time when
-                the timer was inactive. Such triggering is nonetheless
-                subject to the delay imposed by RandomizedDelaySec=. This is
-                useful to catch up on missed runs of the service when the
-                system was powered down.
-              '';
+              persistent = mkOption {
+                default = false;
+                type = types.bool;
+                example = true;
+                description = ''
+                  Takes a boolean argument. If true, the time when the service
+                  unit was last triggered is stored on disk. When the timer is
+                  activated, the service unit is triggered immediately if it
+                  would have been triggered at least once during the time when
+                  the timer was inactive. Such triggering is nonetheless
+                  subject to the delay imposed by RandomizedDelaySec=. This is
+                  useful to catch up on missed runs of the service when the
+                  system was powered down.
+                '';
+              };
             };
-          };
-        }));
+          }
+        )
+      );
     };
   };
 
   config = mkIf (config.services.flakeAutoUpgrade != { }) {
 
-    systemd = let
-      cfgs =
-        mapAttrs' (name: cfg: nameValuePair "flake-auto-upgrade-${name}" cfg)
-        config.services.flakeAutoUpgrade;
-    in {
-      services = mapAttrs' mkServices cfgs;
-      timers = mapAttrs' mkTimers cfgs;
-    };
+    systemd =
+      let
+        cfgs = mapAttrs' (
+          name: cfg: nameValuePair "flake-auto-upgrade-${name}" cfg
+        ) config.services.flakeAutoUpgrade;
+      in
+      {
+        services = mapAttrs' mkServices cfgs;
+        timers = mapAttrs' mkTimers cfgs;
+      };
   };
 }
diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index 12d80fe7b047..9aded65f67ff 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -1,4 +1,5 @@
-import ./make-test-python.nix ({ lib, pkgs, ... }:
+import ./make-test-python.nix (
+  { lib, pkgs, ... }:
 
   let
     inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
@@ -7,78 +8,92 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
     alicePassword = "password";
     aliceUsername = "alice";
     repohome = "/var/www/git/";
-    nixOverlay = (_: prev: {
-      # we have to override nix because we can't build anything
-      # without a substituter for the bootstrapping seed
-      nix = (pkgs.writeShellScriptBin "nix" ''
-        case $@ in
-          *\ flake\ *)
-            echo "newline" >> ./fakeFlake
-            ${getExe pkgs.git} add ./fakeFlake
-            ${getExe pkgs.git} commit -m "Add fake flake"
-            ;;
-          *\ build\ *attr1*)
-            if [ ! -f failFile ]
-            then
-               touch ./result1
-               exit 0
-            else
-               exit 1
-            fi
-            ;;
-          *\ build\ *attr2*)
-            exit 1
-            ;;
-          *\ build\ *attr3*)
-            touch ./result3
-            ;;
-          *\ build\ *attr4*)
-            touch ./result4
-            ;;
-        esac
-      '').overrideAttrs (_: { version = "2.2"; });
+    nixOverlay = (
+      _: prev: {
+        # we have to override nix because we can't build anything
+        # without a substituter for the bootstrapping seed
+        nix =
+          (pkgs.writeShellScriptBin "nix" ''
+            case $@ in
+              *\ flake\ *)
+                echo "newline" >> ./fakeFlake
+                ${getExe pkgs.git} add ./fakeFlake
+                ${getExe pkgs.git} commit -m "Add fake flake"
+                ;;
+              *\ build\ *attr1*)
+                if [ ! -f failFile ]
+                then
+                   touch ./result1
+                   exit 0
+                else
+                   exit 1
+                fi
+                ;;
+              *\ build\ *attr2*)
+                exit 1
+                ;;
+              *\ build\ *attr3*)
+                touch ./result3
+                ;;
+              *\ build\ *attr4*)
+                touch ./result4
+                ;;
+            esac
+          '').overrideAttrs
+            (_: {
+              version = "2.2";
+            });
 
-    });
-  in {
+      }
+    );
+  in
+  {
     name = "flake-auto-upgrade";
-    meta = with pkgs.lib.maintainers; { maintainers = [ StillerHarpo ]; };
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ StillerHarpo ];
+    };
 
     nodes = {
-      builder = { ... }: {
-        services.flakeAutoUpgrade = {
-          http = {
-            remote = "http://gitweb";
-            credentials = {
-              user = aliceUsername;
-              passwordFile = pkgs.writeText "password" alicePassword;
+      builder =
+        { ... }:
+        {
+          services.flakeAutoUpgrade = {
+            http = {
+              remote = "http://gitweb";
+              credentials = {
+                user = aliceUsername;
+                passwordFile = pkgs.writeText "password" alicePassword;
+              };
+              updateBranch = "update";
+              buildAttributes = [
+                {
+                  attr = "attr1";
+                  onFail = [
+                    {
+                      attr = "attr2";
+                      onFail = [ "attr3" ];
+                    }
+                  ];
+                }
+                "attr4"
+              ];
+              gitCryptKeyFile = ./gitCryptKey;
+              failLogInCommitMsg = true;
             };
-            updateBranch = "update";
-            buildAttributes = [
-              {
-                attr = "attr1";
-                onFail = [{
-                  attr = "attr2";
-                  onFail = [ "attr3" ];
-                }];
-              }
-              "attr4"
-            ];
-            gitCryptKeyFile = ./gitCryptKey;
-            failLogInCommitMsg = true;
-          };
-          ssh = {
-            remote = "root@gitweb:${repohome}";
             ssh = {
-              hostKey = "gitweb " + snakeOilPublicKey;
-              key = snakeOilPrivateKey;
+              remote = "root@gitweb:${repohome}";
+              ssh = {
+                hostKey = "gitweb " + snakeOilPublicKey;
+                key = snakeOilPrivateKey;
+              };
+              updateBranch = "update";
+              buildAttributes = [ "attr1" ];
             };
-            updateBranch = "update";
-            buildAttributes = [ "attr1" ];
           };
+          nixpkgs.overlays = [ nixOverlay ];
         };
-        nixpkgs.overlays = [ nixOverlay ];
-      };
-      gitweb = { ... }:
+      gitweb =
+        { ... }:
 
         {
           services.lighttpd = {
@@ -93,9 +108,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
 
             extraConfig = ''
               auth.backend = "plain"
-              auth.backend.plain.userfile = "${
-                pkgs.writeText "userfile" (aliceUsername + ":" + alicePassword)
-              }"
+              auth.backend.plain.userfile = "${pkgs.writeText "userfile" (aliceUsername + ":" + alicePassword)}"
 
               # this must be set to require auth under this domain.
               auth.require = ( "" => ("method" => "basic", "realm" => "example", "require" => "valid-user") )
@@ -108,14 +121,19 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
           };
           networking.firewall.allowedTCPPorts = [ 80 ];
 
-          environment.systemPackages = [ pkgs.git pkgs.git-crypt ];
+          environment.systemPackages = [
+            pkgs.git
+            pkgs.git-crypt
+          ];
 
           services.openssh = {
             enable = true;
-            hostKeys = [{
-              type = "ecdsa";
-              path = "/etc/ssh/ssh_host_ecdsa_key";
-            }];
+            hostKeys = [
+              {
+                type = "ecdsa";
+                path = "/etc/ssh/ssh_host_ecdsa_key";
+              }
+            ];
           };
           users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
           # make ssh key gen deterministic
@@ -129,63 +147,64 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
 
         };
     };
-    testScript = { nodes, ... }: ''
-      start_all()
-      gitweb.wait_for_unit("lighttpd.service")
-      gitweb.succeed("${getExe pkgs.git} init --bare ${repohome} -b main")
-      gitweb.succeed("${getExe pkgs.git} clone ${repohome}")
-      # set the main branch
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git checkout -b main")
-      # we can only bush a branch if it contains a commit
-      gitweb.succeed("echo \"dummy content\" > ./file")
-      gitweb.succeed("echo \"file filter=git-crypt diff=git-crypt\" > ./.gitattributes")
-      gitweb.succeed("cd git; ${getExe pkgs.git-crypt} unlock ${
-        ./gitCryptKey
-      }")
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git add file")
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git add .gitattributes")
-      gitweb.succeed("${getExe pkgs.git} config --global user.email \"<>\"")
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git commit -m \"Initial commit\"")
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git push --set-upstream origin main")
-      gitweb.wait_for_open_port(22)
-      gitweb.wait_for_open_port(80)
-      builder.wait_for_unit("multi-user.target")
-      builder.fail("stat /var/lib/flake-auto-upgrade-ssh/fakeFlake")
-      builder.systemctl("start flake-auto-upgrade-ssh")
-      # flake is added
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/fakeFlake")
-      # attr1 is build
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/result1")
-      # git-crypt file is encrypted
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/file")
-      assert "data" in builder.succeed("${getExe pkgs.file} /var/lib/flake-auto-upgrade-ssh/repo/file")
-      # change own for lighttpd
-      gitweb.succeed("chown lighttpd:lighttpd -R ${repohome}")
-      builder.systemctl("start flake-auto-upgrade-http")
-      # flake is changed again
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
-      assert "2 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.wait_until_succeeds("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
-      # attr1 is build
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result1")
-      # attr4 is build
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result4")
-      # git-crypt file is decrypted
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/file")
-      assert "ASCII text" in builder.succeed("${getExe pkgs.file} /var/lib/flake-auto-upgrade-http/repo/file")
-      # make build of attr1 fail
-      builder.succeed("touch /var/lib/flake-auto-upgrade-http/repo/failFile")
-      builder.sleep(1)
-      builder.systemctl("start flake-auto-upgrade-http")
-      # attr3 is build
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result3")
-      # attr4 is build
-      builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result4")
-      # flake is changed again
-      assert "3 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.succeed("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
-      # Build failure is recorded in the commit message
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git fetch")
-      gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git checkout update")
-      assert "attr1 failed" in gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git log")
-      assert "attr2 failed" in gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git log")
-    '';
-  })
+    testScript =
+      { nodes, ... }:
+      ''
+        start_all()
+        gitweb.wait_for_unit("lighttpd.service")
+        gitweb.succeed("${getExe pkgs.git} init --bare ${repohome} -b main")
+        gitweb.succeed("${getExe pkgs.git} clone ${repohome}")
+        # set the main branch
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git checkout -b main")
+        # we can only bush a branch if it contains a commit
+        gitweb.succeed("echo \"dummy content\" > ./file")
+        gitweb.succeed("echo \"file filter=git-crypt diff=git-crypt\" > ./.gitattributes")
+        gitweb.succeed("cd git; ${getExe pkgs.git-crypt} unlock ${./gitCryptKey}")
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git add file")
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git add .gitattributes")
+        gitweb.succeed("${getExe pkgs.git} config --global user.email \"<>\"")
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git commit -m \"Initial commit\"")
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git push --set-upstream origin main")
+        gitweb.wait_for_open_port(22)
+        gitweb.wait_for_open_port(80)
+        builder.wait_for_unit("multi-user.target")
+        builder.fail("stat /var/lib/flake-auto-upgrade-ssh/fakeFlake")
+        builder.systemctl("start flake-auto-upgrade-ssh")
+        # flake is added
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/fakeFlake")
+        # attr1 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/result1")
+        # git-crypt file is encrypted
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-ssh/repo/file")
+        assert "data" in builder.succeed("${getExe pkgs.file} /var/lib/flake-auto-upgrade-ssh/repo/file")
+        # change own for lighttpd
+        gitweb.succeed("chown lighttpd:lighttpd -R ${repohome}")
+        builder.systemctl("start flake-auto-upgrade-http")
+        # flake is changed again
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
+        assert "2 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.wait_until_succeeds("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
+        # attr1 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result1")
+        # attr4 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result4")
+        # git-crypt file is decrypted
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/file")
+        assert "ASCII text" in builder.succeed("${getExe pkgs.file} /var/lib/flake-auto-upgrade-http/repo/file")
+        # make build of attr1 fail
+        builder.succeed("touch /var/lib/flake-auto-upgrade-http/repo/failFile")
+        builder.sleep(1)
+        builder.systemctl("start flake-auto-upgrade-http")
+        # attr3 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result3")
+        # attr4 is build
+        builder.wait_until_succeeds("stat /var/lib/flake-auto-upgrade-http/repo/result4")
+        # flake is changed again
+        assert "3 /var/lib/flake-auto-upgrade-http/repo/fakeFlake" in builder.succeed("wc -l /var/lib/flake-auto-upgrade-http/repo/fakeFlake")
+        # Build failure is recorded in the commit message
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git fetch")
+        gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git checkout update")
+        assert "attr1 failed" in gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git log")
+        assert "attr2 failed" in gitweb.succeed("${getExe pkgs.git} --git-dir ./git/.git log")
+      '';
+  }
+)
