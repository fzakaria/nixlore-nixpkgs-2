From: "Attila Lendvai" <attila@lendvai.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bee: make it able to start n instances
Date: Sun, 21 Feb 2021 19:25:22 +0000
Message-ID: <113940.patch.8b848a59b945@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940/commits/8b848a59b94560c0b7cee5a5b03c74f581c72e1c
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also update the packages to the new release, v1.0.0

fix umask when creating the password file (#121293).
---
 nixos/modules/module-list.nix                 |   4 +-
 .../modules/services/networking/bee-clef.nix  | 107 -------
 nixos/modules/services/networking/bee.nix     | 149 ---------
 .../services/networking/bee/bee-clef-keys     |  28 ++
 .../services/networking/bee/bee-clef.nix      | 221 ++++++++++++++
 .../services/networking/bee/bee-get-addr      |  57 ++++
 nixos/modules/services/networking/bee/bee.nix | 282 ++++++++++++++++++
 ...ept-default-CONFIGDIR-from-the-envir.patch |  44 ---
 .../bee/0001-nix-diff-for-bee-clef.patch      |  25 ++
 .../bee/0002-nix-diff-for-substituteAll.patch |  25 --
 pkgs/applications/networking/bee/bee-clef.nix |  40 ++-
 pkgs/applications/networking/bee/bee.nix      |  56 ++--
 .../networking/bee/ensure-clef-account        |  21 +-
 pkgs/top-level/all-packages.nix               |   8 +-
 14 files changed, 689 insertions(+), 378 deletions(-)
 delete mode 100644 nixos/modules/services/networking/bee-clef.nix
 delete mode 100644 nixos/modules/services/networking/bee.nix
 create mode 100644 nixos/modules/services/networking/bee/bee-clef-keys
 create mode 100644 nixos/modules/services/networking/bee/bee-clef.nix
 create mode 100644 nixos/modules/services/networking/bee/bee-get-addr
 create mode 100644 nixos/modules/services/networking/bee/bee.nix
 delete mode 100644 pkgs/applications/networking/bee/0001-clef-service-accept-default-CONFIGDIR-from-the-envir.patch
 create mode 100644 pkgs/applications/networking/bee/0001-nix-diff-for-bee-clef.patch
 delete mode 100644 pkgs/applications/networking/bee/0002-nix-diff-for-substituteAll.patch

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4276a625ed6c..5c1660f75641 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -665,8 +665,8 @@
   ./services/networking/atftpd.nix
   ./services/networking/avahi-daemon.nix
   ./services/networking/babeld.nix
-  ./services/networking/bee.nix
-  ./services/networking/bee-clef.nix
+  ./services/networking/bee/bee.nix
+  ./services/networking/bee/bee-clef.nix
   ./services/networking/biboumi.nix
   ./services/networking/bind.nix
   ./services/networking/bitcoind.nix
diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
deleted file mode 100644
index 719714b28982..000000000000
--- a/nixos/modules/services/networking/bee-clef.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-# NOTE for now nothing is installed into /etc/bee-clef/. the config files are used as read-only from the nix store.
-
-with lib;
-let
-  cfg = config.services.bee-clef;
-in {
-  meta = {
-    maintainers = with maintainers; [ attila-lendvai ];
-  };
-
-  ### interface
-
-  options = {
-    services.bee-clef = {
-      enable = mkEnableOption "clef external signer instance for Ethereum Swarm Bee";
-
-      dataDir = mkOption {
-        type = types.nullOr types.str;
-        default = "/var/lib/bee-clef";
-        description = ''
-          Data dir for bee-clef. Beware that some helper scripts may not work when changed!
-          The service itself should work fine, though.
-        '';
-      };
-
-      passwordFile = mkOption {
-        type = types.nullOr types.str;
-        default = "/var/lib/bee-clef/password";
-        description = "Password file for bee-clef.";
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "bee-clef";
-        description = ''
-          User the bee-clef daemon should execute under.
-        '';
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "bee-clef";
-        description = ''
-          Group the bee-clef daemon should execute under.
-        '';
-      };
-    };
-  };
-
-  ### implementation
-
-  config = mkIf cfg.enable {
-    # if we ever want to have rules.js under /etc/bee-clef/
-    # environment.etc."bee-clef/rules.js".source = ${pkgs.bee-clef}/rules.js
-
-    systemd.packages = [ pkgs.bee-clef ]; # include the upstream bee-clef.service file
-
-    systemd.tmpfiles.rules = [
-        "d '${cfg.dataDir}/'         0750 ${cfg.user} ${cfg.group}"
-        "d '${cfg.dataDir}/keystore' 0700 ${cfg.user} ${cfg.group}"
-      ];
-
-    systemd.services.bee-clef = {
-      path = [
-        # these are needed for the ensure-clef-account script
-        pkgs.coreutils
-        pkgs.gnused
-        pkgs.gawk
-      ];
-
-      wantedBy = [ "bee.service" "multi-user.target" ];
-
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStartPre = ''${pkgs.bee-clef}/share/bee-clef/ensure-clef-account "${cfg.dataDir}" "${pkgs.bee-clef}/share/bee-clef/"'';
-        ExecStart = [
-          "" # this hides/overrides what's in the original entry
-          "${pkgs.bee-clef}/share/bee-clef/bee-clef-service start"
-        ];
-        ExecStop = [
-          "" # this hides/overrides what's in the original entry
-          "${pkgs.bee-clef}/share/bee-clef/bee-clef-service stop"
-        ];
-        Environment = [
-          "CONFIGDIR=${cfg.dataDir}"
-          "PASSWORD_FILE=${cfg.passwordFile}"
-        ];
-      };
-    };
-
-    users.users = optionalAttrs (cfg.user == "bee-clef") {
-      bee-clef = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        isSystemUser = true;
-        description = "Daemon user for the bee-clef service";
-      };
-    };
-
-    users.groups = optionalAttrs (cfg.group == "bee-clef") {
-      bee-clef = {};
-    };
-  };
-}
diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
deleted file mode 100644
index 8a77ce23ab4d..000000000000
--- a/nixos/modules/services/networking/bee.nix
+++ /dev/null
@@ -1,149 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-let
-  cfg = config.services.bee;
-  format = pkgs.formats.yaml {};
-  configFile = format.generate "bee.yaml" cfg.settings;
-in {
-  meta = {
-    # doc = ./bee.xml;
-    maintainers = with maintainers; [ attila-lendvai ];
-  };
-
-  ### interface
-
-  options = {
-    services.bee = {
-      enable = mkEnableOption "Ethereum Swarm Bee";
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.bee;
-        defaultText = "pkgs.bee";
-        example = "pkgs.bee-unstable";
-        description = "The package providing the bee binary for the service.";
-      };
-
-      settings = mkOption {
-        type = format.type;
-        description = ''
-          Ethereum Swarm Bee configuration. Refer to
-          <link xlink:href="https://gateway.ethswarm.org/bzz/docs.swarm.eth/docs/installation/configuration/"/>
-          for details on supported values.
-        '';
-      };
-
-      daemonNiceLevel = mkOption {
-        type = types.int;
-        default = 0;
-        description = ''
-          Daemon process priority for bee.
-          0 is the default Unix process priority, 19 is the lowest.
-        '';
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "bee";
-        description = ''
-          User the bee binary should execute under.
-        '';
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "bee";
-        description = ''
-          Group the bee binary should execute under.
-        '';
-      };
-    };
-  };
-
-  ### implementation
-
-  config = mkIf cfg.enable {
-    assertions = [
-      { assertion = (hasAttr "password" cfg.settings) != true;
-        message = ''
-          `services.bee.settings.password` is insecure. Use `services.bee.settings.password-file` or `systemd.services.bee.serviceConfig.EnvironmentFile` instead.
-        '';
-      }
-      { assertion = (hasAttr "swap-endpoint" cfg.settings) || (cfg.settings.swap-enable or true == false);
-        message = ''
-          In a swap-enabled network a working Ethereum blockchain node is required. You must specify one using `services.bee.settings.swap-endpoint`, or disable `services.bee.settings.swap-enable` = false.
-        '';
-      }
-    ];
-
-    warnings = optional (! config.services.bee-clef.enable) "The bee service requires an external signer. Consider setting `config.services.bee-clef.enable` = true";
-
-    services.bee.settings = {
-      data-dir             = lib.mkDefault "/var/lib/bee";
-      password-file        = lib.mkDefault "/var/lib/bee/password";
-      clef-signer-enable   = lib.mkDefault true;
-      clef-signer-endpoint = lib.mkDefault "/var/lib/bee-clef/clef.ipc";
-      swap-endpoint        = lib.mkDefault "https://rpc.slock.it/goerli";
-    };
-
-    systemd.packages = [ cfg.package ]; # include the upstream bee.service file
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.settings.data-dir}' 0750 ${cfg.user} ${cfg.group}"
-    ];
-
-    systemd.services.bee = {
-      requires = optional config.services.bee-clef.enable
-        "bee-clef.service";
-
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        Nice = cfg.daemonNiceLevel;
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = [
-          "" # this hides/overrides what's in the original entry
-          "${cfg.package}/bin/bee --config=${configFile} start"
-        ];
-      };
-
-      preStart = with cfg.settings; ''
-        if ! test -f ${password-file}; then
-          < /dev/urandom tr -dc _A-Z-a-z-0-9 2> /dev/null | head -c32 > ${password-file}
-          chmod 0600 ${password-file}
-          echo "Initialized ${password-file} from /dev/urandom"
-        fi
-        if [ ! -f ${data-dir}/keys/libp2p.key ]; then
-          ${cfg.package}/bin/bee init --config=${configFile} >/dev/null
-          echo "
-Logs:   journalctl -f -u bee.service
-
-Bee has SWAP enabled by default and it needs ethereum endpoint to operate.
-It is recommended to use external signer with bee.
-Check documentation for more info:
-- SWAP https://docs.ethswarm.org/docs/installation/manual#swap-bandwidth-incentives
-- External signer https://docs.ethswarm.org/docs/installation/bee-clef
-
-After you finish configuration run 'sudo bee-get-addr'."
-        fi
-      '';
-    };
-
-    users.users = optionalAttrs (cfg.user == "bee") {
-      bee = {
-        group = cfg.group;
-        home = cfg.settings.data-dir;
-        isSystemUser = true;
-        description = "Daemon user for Ethereum Swarm Bee";
-        extraGroups = optional config.services.bee-clef.enable
-          config.services.bee-clef.group;
-      };
-    };
-
-    users.groups = optionalAttrs (cfg.group == "bee") {
-      bee = {};
-    };
-  };
-}
diff --git a/nixos/modules/services/networking/bee/bee-clef-keys b/nixos/modules/services/networking/bee/bee-clef-keys
new file mode 100644
index 000000000000..f4f7f6df3f84
--- /dev/null
+++ b/nixos/modules/services/networking/bee/bee-clef-keys
@@ -0,0 +1,28 @@
+#!@shell@
+
+if [ -z ${1} ]; then
+    echo "Usage: $0 [node-id]
+
+Extracts the clef secret keys and the password from the data directory into the user's home directory."
+    exit 1
+fi
+
+sharedDataDir="@dataDir@/@swarm@/"
+dataDir="${sharedDataDir}/$1"
+
+_USER=$(whoami)
+_GROUP=$(id -gn)
+_HOME=$(eval echo ~$USER)
+_DATE=$(date +%s)
+
+sudo sh -c "install -o ${_USER} -g ${_GROUP} ${dataDir}/keystore/$(sudo ls -1 ${dataDir}/keystore/ | head -1) ${_HOME}/bee-clef-key-${_DATE}.json" && \
+  echo "Key exported to ${_HOME}/bee-clef-key-${_DATE}.json"
+if command -v xclip >/dev/null 2>&1; then
+    sudo sh -c "cat ${sharedDataDir}/password | xclip -selection c" && \
+      echo "Password loaded into clipboard and ready to be pasted"
+else
+    sudo sh -c "install -o ${_USER} -g ${_GROUP} @dataDir@/password ${_HOME}/bee-clef-password-${_DATE}.txt" && \
+      echo "Pass exported to ${_HOME}/bee-clef-password-${_DATE}.txt"
+fi
+
+echo "All done."
diff --git a/nixos/modules/services/networking/bee/bee-clef.nix b/nixos/modules/services/networking/bee/bee-clef.nix
new file mode 100644
index 000000000000..3b9ed763b8f5
--- /dev/null
+++ b/nixos/modules/services/networking/bee/bee-clef.nix
@@ -0,0 +1,221 @@
+{ config, lib, pkgs, ... }:
+
+# NOTE: for now nothing is installed into /etc/bee-clef/. The config
+# files are used as read-only from the nix store, because they are
+# not really variable. Open an issue if you need to change them.
+
+with lib;
+let
+  cfg = config.services.bee-clef;
+
+  deriveDataDir = id:
+    "${cfg.dataDir}/${config.services.bee.swarm or ""}/${toString id}/";
+
+  makeSystemdTmpfilesEntry = id:
+    let
+      dir = deriveDataDir id;
+    in
+      [
+        "d '${dir}'          0750 ${cfg.user} ${cfg.group}"
+        "d '${dir}/keystore' 0700 ${cfg.user} ${cfg.group}"
+      ];
+
+  makeSystemdServiceEntry = id:
+    let
+      dataDir        = deriveDataDir id;
+      namePostfix    = if id == null then "" else "-${toString id}";
+    in {
+      name = "bee-clef${namePostfix}";
+      value = {
+        path = [
+          # these are needed for the ensure-clef-account script
+          pkgs.coreutils
+          pkgs.gnused
+          pkgs.gawk
+        ];
+
+        wants    = [ "network.target" ];
+        wantedBy = [ "bee${namePostfix}.service" "multi-user.target" ];
+
+        serviceConfig = {
+          Nice = cfg.daemonNiceLevel;
+          NoNewPrivileges = true;
+          User = cfg.user;
+          Group = cfg.group;
+          ExecStartPre = ''${cfg.package}/share/bee-clef/ensure-clef-account'';
+          ExecStart = "${cfg.package}/share/bee-clef/bee-clef-service start";
+          ExecStop ="${cfg.package}/share/bee-clef/bee-clef-service stop";
+          Environment = [
+            # The size of clef's audit log is not trivial, so let's wait with
+            # the introduction of more complexity until a real need shows up.
+            #''"AUDIT_LOG_FILE=${cfg.auditLogDir}/clef-audit-log${namePostfix}.log"''
+            ''"CONFIG_DIR=${cfg.package}/share/bee-clef/"''
+            ''"DATA_DIR=${dataDir}"''
+            ''"PASSWORD_FILE=${cfg.passwordFile}"''
+            ''"BEE_CLEF_CHAIN_ID=${toString cfg.chainId}"''
+          ];
+          Restart = "on-failure";
+          RestartSec = 5;
+        } // optionalAttrs (cfg.daemonIOSchedulingClass != null) {
+          IOSchedulingClass = cfg.daemonIOSchedulingClass;
+        } // optionalAttrs (cfg.daemonIOSchedulingPriority != null) {
+          IOSchedulingPriority = cfg.daemonIOSchedulingPriority;
+        };
+      };
+    };
+
+in {
+  meta = {
+    maintainers = with maintainers; [ attila-lendvai ];
+  };
+
+  ### interface
+
+  options = {
+    services.bee-clef = {
+      package = mkOption {
+        type = types.package;
+        default = pkgs.bee-clef;
+        defaultText = "pkgs.bee-clef";
+        example = "pkgs.bee-clef-unstable";
+        description = "The package providing the bee-clef files for the service.";
+      };
+
+      dataDir = mkOption {
+        type = types.nullOr types.path;
+        default = "/var/lib/bee-clef";
+        description = ''
+          Base directory for bee-clef instances. Each instance will be under a subdirectory named `[0..n]`.
+        '';
+      };
+
+      passwordFile = mkOption {
+        type = types.nullOr types.path;
+        default = "/var/lib/bee-clef/password";
+        description = ''
+          Password file shared by each bee-clef instance. Will be generated from `/dev/urandom` when missing.
+        '';
+      };
+
+      chainId = mkOption {
+        type = types.nullOr types.int;
+        default = {
+          testnet = 5;   # Ethereum Goerli testnet
+          mainnet = 100; # xDai chain
+        }.${config.services.bee.swarm or "testnet"};
+        description = ''
+          The value of the `--chainid` argument of the `clef` binary; i.e. which blockchain `clef` should connect to.
+          Certain elements in the Bee's configuration must match that of Clef's. Unless you know what you're doing, you should rather set the `config.services.bee.settings.swarm` variable instead, that will affect the default of this option, too.
+        '';
+      };
+
+      instanceCount = mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        # NOTE: this could work, and is simpler, except it breaks the building of the manual
+        # default = if config.services.bee.settings.clef-signer-enable or false
+        #           then config.services.bee.instanceCount
+        #           else 0;
+        description = ''
+          The number of clef instances to start up. Each Bee node must have its own exclusive clef instance.
+          When `config.services.bee.settings.clef-signer-enable` is true, then it defaults to `config.services.bee.instanceCount`.
+        '';
+      };
+
+      daemonNiceLevel = mkOption {
+        type = with types; nullOr int;
+        description = ''
+          Daemon process priority for bee-clef.
+          0 is the default Unix process priority, 19 is the lowest.
+        '';
+      };
+
+      daemonIOSchedulingClass = mkOption {
+        type = with types; nullOr (either int str);
+        default = null;
+        example = "idle";
+        description = ''
+          IOSchedulingClass for the daemon process. Takes an integer between 0 and 3 or one of the strings `none`, `realtime`, `best-effort`, or `idle`.
+        '';
+      };
+
+      daemonIOSchedulingPriority = mkOption {
+        type = with types; nullOr (either int str);
+        default = null;
+        description = ''
+          Takes an integer between 0 (highest priority) and 7 (lowest priority). The available priorities depend on the selected I/O scheduling class (see above).
+        '';
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "bee-clef";
+        description = ''
+          User the bee-clef daemon should execute under.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "bee-clef";
+        description = ''
+          Group the bee-clef daemon should execute under.
+        '';
+      };
+    };
+  };
+
+  ### implementation
+
+  config = let
+    instanceCount = if cfg.instanceCount == null
+                    then
+                      (if config.services.bee.settings.clef-signer-enable or false
+                       then config.services.bee.instanceCount or 0
+                       else 0)
+                    else cfg.instanceCount;
+  in
+    mkIf (0 < instanceCount) {
+      # if we ever want to have rules.js under /etc/bee-clef/
+      # environment.etc."bee-clef/rules.js".source = ${cfg.package}/rules.js
+
+      environment.systemPackages =
+        let
+          bee-clef-cli-tools = pkgs.stdenv.mkDerivation {
+            name = "bee-clef-cli-tools";
+            buildInputs = with pkgs; [ coreutils ];
+            buildCommand = ''
+              mkdir -p $out/bin/
+              substituteAll ${./bee-clef-keys} $out/bin/bee-clef-keys
+              chmod +x $out/bin/bee-clef-keys
+            '';
+            inherit (pkgs.stdenv) shell;
+            inherit (cfg) dataDir;
+            inherit (config.services.bee) swarm;
+          };
+        in [ bee-clef-cli-tools ];
+
+      systemd.tmpfiles.rules =
+        (concatLists (genList makeSystemdTmpfilesEntry instanceCount))
+        ++
+        [
+          "d '${cfg.dataDir}/' 0750 ${cfg.user} ${cfg.group}"
+          "d '${cfg.dataDir}/${config.services.bee.swarm or ""}/' 0750 ${cfg.user} ${cfg.group}"
+        ];
+
+      systemd.services = listToAttrs (genList makeSystemdServiceEntry instanceCount);
+
+      users.users = optionalAttrs (cfg.user == "bee-clef") {
+        bee-clef = {
+          group = cfg.group;
+          home = cfg.dataDir;
+          isSystemUser = true;
+          description = "Daemon user for the bee-clef service";
+        };
+      };
+
+      users.groups = optionalAttrs (cfg.group == "bee-clef") {
+        bee-clef = {};
+      };
+    };
+}
diff --git a/nixos/modules/services/networking/bee/bee-get-addr b/nixos/modules/services/networking/bee/bee-get-addr
new file mode 100644
index 000000000000..84b74cd83bba
--- /dev/null
+++ b/nixos/modules/services/networking/bee/bee-get-addr
@@ -0,0 +1,57 @@
+#!@shell@
+
+beeConfigFiles=(@beeConfigFiles@)
+
+if [[ -z $1 ]]; then
+    echo "Usage: $0 node-id
+
+Prints the Bee node's Ethereum address."
+    exit 1
+fi
+
+sharedDataDir="@dataDir@"
+dataDir="${sharedDataDir}/$1"
+
+if [[ $(id -u) -ne 0 ]]; then
+    echo "
+This script requires root priviledges, use sudo.
+"
+    exit 1
+fi
+
+if [ ! -d ${dataDir} ]; then
+    echo "something went wrong, couldn't read '${dataDir}'"
+    exit 1
+fi
+
+RESP=$(@package@/bin/bee init --config ${beeConfigFiles[$1]} 2>&1)
+
+case "$RESP" in
+    Error*|*'No such file'*)
+        echo "
+The bee node has returned an error, probably because the bee-clef external signer is enabled, but the node couldn't connect to it.
+
+Check https://docs.ethswarm.org/ for more info.
+
+Fix the configuration and try again.
+
+The node's output was:
+        "
+        echo "$RESP"
+        ;;
+    *)
+        ETH_ADDRESS=$(echo "$RESP" | grep ethereum | cut -d' ' -f6 | tr -d '"')
+
+        echo "
+Please make sure there is sufficient ETH and BZZ available on the node's Ethereum address: $ETH_ADDRESS.
+
+You can get both Goerli ETH and Goerli BZZ via the Bzzaar at https://bzz.ethswarm.org/?transaction=buy&amount=10&slippage=30&receiver=0x$ETH_ADDRESS
+
+Or you can join us on Discord (at https://discord.gg/ykCupZMuww) and ask our bot for a sprinkle in the #faucet-request channel.
+
+Once the node's wallet has received the funds it will begin joining the Swarm network.
+
+See the docs for more at https://docs.ethswarm.org/docs/.
+"
+        ;;
+esac
diff --git a/nixos/modules/services/networking/bee/bee.nix b/nixos/modules/services/networking/bee/bee.nix
new file mode 100644
index 000000000000..c9973431da13
--- /dev/null
+++ b/nixos/modules/services/networking/bee/bee.nix
@@ -0,0 +1,282 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.bee;
+  format = pkgs.formats.yaml {};
+in {
+  meta = {
+    # doc = ./bee.xml;
+    maintainers = with maintainers; [ attila-lendvai ];
+  };
+
+  ### interface
+
+  options = {
+    services.bee = {
+
+      swarm = mkOption {
+        type = types.nullOr (types.enum [ "mainnet" "testnet" ]);
+        default = "testnet";
+        description = ''
+          Which swarm the bee node(s) should join. The value of this option will affect the default values of the following Bee settings: `chain-id`, `network-id`, `swap-endpoint`.
+          If you want to configure these options by hand, then set `config.services.bee.swarm` to `null`.
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.bee;
+        defaultText = "pkgs.bee";
+        example = "pkgs.bee-unstable";
+        description = "The package providing the bee binary for the service.";
+      };
+
+      dataDir = mkOption {
+        type = types.nullOr types.path;
+        default = "/var/lib/bee";
+        description = ''
+          Data base directory for bee instances. Each instance will be under a subdirectory from [0..n]. Changing this from the default may break some auxiliary scripts.
+        '';
+      };
+
+      instanceCount = mkOption {
+        type = types.ints.unsigned;
+        default = 0;
+        description = "The number of clef instances to start up. Each bee node must have its own exclusive clef instance.";
+      };
+
+      apiPortBase = mkOption {
+        type = types.nullOr types.int;
+        default = 1600;
+        description = ''
+        '';
+      };
+
+      debugApiPortBase = mkOption {
+        type = types.nullOr types.int;
+        default = 1700;
+        description = ''
+        '';
+      };
+
+      p2pPortBase = mkOption {
+        type = types.nullOr types.int;
+        default = 1800;
+        description = ''
+        '';
+      };
+
+      settings = mkOption {
+        type = format.type;
+        description = ''
+          Ethereum Swarm Bee configuration. Refer to
+          <link xlink:href="https://gateway.ethswarm.org/bzz/docs.swarm.eth/docs/installation/configuration/"/>
+          for details on supported values.
+        '';
+      };
+
+      daemonNiceLevel = mkOption {
+        type = with types; nullOr int;
+        description = ''
+          Daemon process priority for bee.
+          0 is the default Unix process priority, 19 is the lowest.
+        '';
+      };
+
+      daemonIOSchedulingClass = mkOption {
+        type = with types; nullOr (either int str);
+        default = null;
+        example = "idle";
+        description = ''
+          IOSchedulingClass for the daemon process. Takes an integer between 0 and 3 or one of the strings `none`, `realtime`, `best-effort`, or `idle`.
+        '';
+      };
+
+      daemonIOSchedulingPriority = mkOption {
+        type = with types; nullOr (either int str);
+        default = null;
+        description = ''
+          Takes an integer between 0 (highest priority) and 7 (lowest priority). The available priorities depend on the selected I/O scheduling class (see above).
+        '';
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "bee";
+        description = ''
+          User the bee binary should execute under.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "bee";
+        description = ''
+          Group the bee binary should execute under.
+        '';
+      };
+    };
+  };
+
+  ### implementation
+
+  config =
+    let
+      serviceEntries = genList makeSystemdServiceEntry cfg.instanceCount;
+      beeConfigFiles = forEach serviceEntries head;
+
+      deriveDataDir = id:
+        "${cfg.dataDir}/${cfg.swarm or ""}/${toString id}/";
+
+      makeSystemdTmpfilesEntry = id:
+        [
+          "d '${deriveDataDir id}' 0750 ${cfg.user} ${cfg.group}"
+        ];
+
+      makeSystemdServiceEntry = id:
+        let
+          dataDir        = deriveDataDir id;
+          namePostfix    = if id == null then "" else "-${toString id}";
+          serviceName    = "bee${namePostfix}";
+          configFile     = format.generate "bee.yaml" settings;
+          settings       = cfg.settings // {
+            data-dir = dataDir;
+            # TODO assert that these are not set by the user?
+            # TODO ideally, this should call the relevant function in bee-clef.nix... but how?
+            clef-signer-endpoint = "${config.services.bee-clef.dataDir}/${config.services.bee.swarm or ""}/${toString id}/clef.ipc";
+            p2p-addr       = ":${toString (cfg.p2pPortBase + id)}";
+            api-addr       = ":${toString (cfg.apiPortBase + id)}";
+            debug-api-addr = ":${toString (cfg.debugApiPortBase + id)}";
+          };
+        in [ configFile {
+          name = serviceName;
+          value = {
+            requires = optional (config.services.bee-clef.instanceCount != null &&
+                                 0 < config.services.bee-clef.instanceCount)
+              "bee-clef${namePostfix}.service";
+
+            wants    = [ "network.target" ];
+            wantedBy = [ "multi-user.target" ];
+
+            unitConfig = {
+              Description = "Bee - Ethereum Swarm node";
+              Documentation = "https://docs.ethswarm.org";
+            };
+
+            serviceConfig = {
+              Nice = cfg.daemonNiceLevel;
+              NoNewPrivileges = true;
+              User = cfg.user;
+              Group = cfg.group;
+              ExecStart = "${cfg.package}/bin/bee --config=${configFile} start";
+              Restart = "on-failure";
+              RestartSec = 5;
+              LimitNOFILE = 65535;   # Let's increase the ulimit, because LevelDB performs better with a large db-open-files-limit
+            } // optionalAttrs (cfg.daemonIOSchedulingClass != null) {
+              IOSchedulingClass = cfg.daemonIOSchedulingClass;
+            } // optionalAttrs (cfg.daemonIOSchedulingPriority != null) {
+              IOSchedulingPriority = cfg.daemonIOSchedulingPriority;
+            };
+
+            preStart = with settings; ''
+              umask 0077
+              if [ ! -f ${password-file} ]; then
+                < /dev/urandom tr -dc _A-Z-a-z-0-9 2> /dev/null | head -c32 > ${password-file}
+                echo "Initialized ${password-file} from /dev/urandom"
+              fi
+              if [ ! -f ${data-dir}/keys/libp2p.key ]; then
+                ${cfg.package}/bin/bee init --config=${configFile} >/dev/null
+                echo "
+    Logs:   journalctl -f -u ${serviceName}
+
+    Bee has SWAP enabled by default and it needs and Ethereum endpoint to operate.
+    It is recommended to use an external signer with bee, e.g. go-ethereum's clef.
+    Check the documentation for more information:
+    - SWAP https://docs.ethswarm.org/docs/installation/manual#swap-bandwidth-incentives
+    - External signer https://docs.ethswarm.org/docs/installation/bee-clef
+
+    To get the node's Ethereum address check the logs, or run 'sudo bee-get-addr ${toString id}'."
+              fi
+            '';
+          };
+        }];
+    in
+      mkIf (0 < cfg.instanceCount) {
+        assertions = [
+          { assertion = cfg.instanceCount < 50;
+            message = ''
+              `services.bee.settings.instanceCount` is larger than 50. Are you sure?
+            '';
+          }
+          { assertion = ! (hasAttr "password" cfg.settings);
+            message = ''
+              `services.bee.settings.password` is insecure. Use `services.bee.settings.password-file` or `systemd.services.bee.serviceConfig.EnvironmentFile` instead.
+            '';
+          }
+          { assertion = (hasAttr "swap-endpoint" cfg.settings) || (cfg.settings.swap-enable or true == false);
+            message = ''
+              In a swap-enabled network a working Ethereum blockchain node is required. You must specify one using `services.bee.settings.swap-endpoint`. Disabling swap on the public network using `services.bee.settings.swap-enable = false` is not recommended, it's required for normal operation.
+              You may either run your own <link xlink:href="https://www.xdaichain.com/">xDai</link> node when connecting to the Swarm `mainnet`, or <link xlink:href="https://goerli.net/">Görli</link> node when connecting to the `testnet`, or you may also subscribe to a service that gives you access to these blockchains. Please visit <link xlink:href="https://docs.ethswarm.org/docs/working-with-bee/configuration#swap-endpoint">the official Bee documentation</link> for more information.
+            '';
+          }
+        ];
+
+        warnings =
+          optional (cfg.instanceCount > 1 && any (x: hasAttr x cfg.settings) ["data-dir" "clef-signer-endpoint" "p2p-addr" "api-addr" "debug-api-addr"])
+            "You used `services.bee.instanceCount` to start multiple instances, but also specified one of the following bee config attributes that will be thus ignored: `api-addr` `data-dir` `debug-api-addr` `p2p-addr` `clef-signer-endpoint`.";
+
+        services.bee.settings = rec {
+          password-file        = lib.mkDefault "/var/lib/bee/password";
+          clef-signer-enable   = lib.mkDefault true;
+          mainnet              = lib.mkIf (cfg.swarm == "mainnet") true;
+          network-id           = lib.mkIf (cfg.swarm != null) {
+            testnet = 10;
+            mainnet = 1;
+          }.${cfg.swarm};
+        };
+
+        systemd.services = listToAttrs (forEach serviceEntries (x: elemAt x 1));
+
+        environment.systemPackages =
+          let
+            bee-cli-tools = pkgs.stdenv.mkDerivation {
+              name = "bee-cli-tools";
+              buildInputs = with pkgs; [ coreutils gnugrep ];
+              buildCommand = ''
+                mkdir -p $out/bin/
+                substituteAll ${./bee-get-addr} $out/bin/bee-get-addr
+                chmod +x $out/bin/bee-get-addr
+              '';
+              inherit (pkgs.stdenv) shell;
+              inherit (cfg) package dataDir;
+              inherit beeConfigFiles;
+            };
+          in [ bee-cli-tools ];
+
+        systemd.tmpfiles.rules =
+          (concatLists (genList makeSystemdTmpfilesEntry cfg.instanceCount))
+          ++
+          [
+            "d '${dirOf cfg.settings.password-file}' 0750 ${cfg.user} ${cfg.group}"
+            "d '${cfg.dataDir}/'                     0750 ${cfg.user} ${cfg.group}"
+            "d '${cfg.dataDir}/${cfg.swarm or ""}/'  0750 ${cfg.user} ${cfg.group}"
+          ];
+
+        users.users = optionalAttrs (cfg.user == "bee") {
+          bee = {
+            group = cfg.group;
+            home = cfg.dataDir;
+            isSystemUser = true;
+            description = "Daemon user for Ethereum Swarm Bee";
+            extraGroups = optional cfg.settings.clef-signer-enable or false
+              # because we need to be able to read the clef.ipc file
+              config.services.bee-clef.group;
+          };
+        };
+
+        users.groups = optionalAttrs (cfg.group == "bee") {
+          bee = {};
+        };
+      };
+}
diff --git a/pkgs/applications/networking/bee/0001-clef-service-accept-default-CONFIGDIR-from-the-envir.patch b/pkgs/applications/networking/bee/0001-clef-service-accept-default-CONFIGDIR-from-the-envir.patch
deleted file mode 100644
index fb551646b7c6..000000000000
--- a/pkgs/applications/networking/bee/0001-clef-service-accept-default-CONFIGDIR-from-the-envir.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 04933c578f51aa1f536991318dc5aede57f81c0d Mon Sep 17 00:00:00 2001
-From: Attila Lendvai <attila@lendvai.name>
-Date: Sat, 30 Jan 2021 14:02:02 +0100
-Subject: [PATCH 1/2] clef-service: accept default CONFIGDIR from the
- environment
-
----
- packaging/bee-clef-service | 15 ++++++++++-----
- 1 file changed, 10 insertions(+), 5 deletions(-)
-
-diff --git a/packaging/bee-clef-service b/packaging/bee-clef-service
-index 10bcd92..34c7edd 100755
---- a/packaging/bee-clef-service
-+++ b/packaging/bee-clef-service
-@@ -1,16 +1,21 @@
- #!/usr/bin/env sh
- 
- start() {
--    KEYSTORE=/var/lib/bee-clef/keystore
--    CONFIGDIR=/var/lib/bee-clef
-+    if [ -z "$CONFIGDIR" ]; then
-+        CONFIGDIR=/var/lib/bee-clef
-+    fi
-+    if [ -z "$PASSWORD_FILE" ]; then
-+        PASSWORD_FILE=${CONFIGDIR}/password
-+    fi
-+    KEYSTORE=${CONFIGDIR}/keystore
-+    SECRET=$(cat ${PASSWORD_FILE})
-     CHAINID=5
--    SECRET=$(cat /var/lib/bee-clef/password)
-     # clef with every start sets permissions back to 600
--    (sleep 4; chmod 660 /var/lib/bee-clef/clef.ipc) &
-+    (sleep 4; chmod 660 ${CONFIGDIR}/clef.ipc) &
-     ( sleep 2; cat << EOF
- { "jsonrpc": "2.0", "id":1, "result": { "text":"$SECRET" } }
- EOF
--) | clef --stdio-ui --keystore $KEYSTORE --configdir $CONFIGDIR --chainid $CHAINID --rules /etc/bee-clef/rules.js --nousb --4bytedb-custom /etc/bee-clef/4byte.json --pcscdpath "" --auditlog "" --loglevel 3 --ipcpath /var/lib/bee-clef
-+) | clef --stdio-ui --keystore $KEYSTORE --configdir $CONFIGDIR --chainid $CHAINID --rules /etc/bee-clef/rules.js --nousb --4bytedb-custom /etc/bee-clef/4byte.json --pcscdpath "" --auditlog "" --loglevel 3 --ipcpath ${CONFIGDIR}
- }
- 
- stop() {
--- 
-2.29.2
-
diff --git a/pkgs/applications/networking/bee/0001-nix-diff-for-bee-clef.patch b/pkgs/applications/networking/bee/0001-nix-diff-for-bee-clef.patch
new file mode 100644
index 000000000000..f709d0bd0de8
--- /dev/null
+++ b/pkgs/applications/networking/bee/0001-nix-diff-for-bee-clef.patch
@@ -0,0 +1,25 @@
+From dc0da3a6b745c77f0cdd11f84035910a7efd3fcb Mon Sep 17 00:00:00 2001
+From: Attila Lendvai <attila@lendvai.name>
+Date: Sat, 30 Jan 2021 15:24:57 +0100
+Subject: [PATCH] nix diff for bee-clef
+
+---
+ packaging/bee-clef-service | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/packaging/bee-clef-service b/packaging/bee-clef-service
+index f079140..f6d2b32 100755
+--- a/packaging/bee-clef-service
++++ b/packaging/bee-clef-service
+@@ -34,7 +34,7 @@ start() {
+         fi
+     done
+     ) &
+-    clef --stdio-ui --keystore $KEYSTORE --configdir ${DATA_DIR} --chainid $CHAINID --rules ${CONFIG_DIR}/rules.js --nousb --lightkdf --4bytedb-custom ${CONFIG_DIR}/4byte.json --pcscdpath "" --auditlog "" --loglevel 3 --ipcpath ${DATA_DIR} < ${DATA_DIR}/stdin | tee ${DATA_DIR}/stdout
++    @clefBinary@ --stdio-ui --keystore $KEYSTORE --configdir ${DATA_DIR} --chainid $CHAINID --rules ${CONFIG_DIR}/rules.js --nousb --lightkdf --4bytedb-custom ${CONFIG_DIR}/4byte.json --pcscdpath "" --auditlog "${AUDIT_LOG_FILE}" --loglevel 3 --ipcpath ${DATA_DIR} < ${DATA_DIR}/stdin | tee ${DATA_DIR}/stdout
+ }
+ 
+ stop() {
+-- 
+2.29.2
+
diff --git a/pkgs/applications/networking/bee/0002-nix-diff-for-substituteAll.patch b/pkgs/applications/networking/bee/0002-nix-diff-for-substituteAll.patch
deleted file mode 100644
index 611aed0b890a..000000000000
--- a/pkgs/applications/networking/bee/0002-nix-diff-for-substituteAll.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 1a1ab986245e8b74648a1a0adb5d1c7019561d18 Mon Sep 17 00:00:00 2001
-From: Attila Lendvai <attila@lendvai.name>
-Date: Sat, 30 Jan 2021 15:24:57 +0100
-Subject: [PATCH 2/2] nix diff for substituteAll
-
----
- packaging/bee-clef-service | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/packaging/bee-clef-service b/packaging/bee-clef-service
-index 34c7edd..31e9d95 100755
---- a/packaging/bee-clef-service
-+++ b/packaging/bee-clef-service
-@@ -15,7 +15,7 @@ start() {
-     ( sleep 2; cat << EOF
- { "jsonrpc": "2.0", "id":1, "result": { "text":"$SECRET" } }
- EOF
--) | clef --stdio-ui --keystore $KEYSTORE --configdir $CONFIGDIR --chainid $CHAINID --rules /etc/bee-clef/rules.js --nousb --4bytedb-custom /etc/bee-clef/4byte.json --pcscdpath "" --auditlog "" --loglevel 3 --ipcpath ${CONFIGDIR}
-+) | @clefBinary@ --stdio-ui --keystore $KEYSTORE --configdir $CONFIGDIR --chainid $CHAINID --rules @out@/share/bee-clef/rules.js --nousb --4bytedb-custom @out@/share/bee-clef/4byte.json --pcscdpath "" --auditlog "" --loglevel 3 --ipcpath ${CONFIGDIR}
- }
- 
- stop() {
--- 
-2.29.2
-
diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
index 9e36f8670d46..fae4cf5cf8e5 100644
--- a/pkgs/applications/networking/bee/bee-clef.nix
+++ b/pkgs/applications/networking/bee/bee-clef.nix
@@ -1,37 +1,51 @@
 { version ? "release", stdenv, lib, fetchFromGitHub, go-ethereum }:
 
+let
+
+  versionSpec = rec {
+    unstable = rec {
+      pname = "bee-clef-unstable";
+      version = "2021-06-24";
+      rev = "cc816b56526c575b325122f1b65a20258e30ac2c";
+      hash = "sha256:1dr3ghj8l28mq9w03nv1lv2df54c6r5vnqnjksgzji0zb64nf0ja";
+    };
+    release = rec {
+      pname = "bee-clef";
+      version = "0.5.0";
+      rev = "v${version}";
+      hash = "sha256:1dr3ghj8l28mq9w03nv1lv2df54c6r5vnqnjksgzji0zb64nf0ja";
+    };
+  }.${version};
+
+in
+
 stdenv.mkDerivation rec {
-  pname = "bee-clef";
-  version = "0.4.7";
+  inherit (versionSpec) pname version;
 
   src = fetchFromGitHub {
     owner = "ethersphere";
     repo = "bee-clef";
-    rev = "refs/tags/v${version}";
-    sha256 = "1sfwql0kvnir8b9ggpqcyc0ar995gxgfbhqb1xpfzp6wl0g3g4zz";
+    inherit (versionSpec) rev hash;
   };
 
-  buildInputs = [ go-ethereum ];
+  buildInputs = [ go-ethereum.clef ];
 
-  clefBinary = "${go-ethereum}/bin/clef";
+  clefBinary = "${go-ethereum.clef}/bin/clef";
 
   patches = [
-    ./0001-clef-service-accept-default-CONFIGDIR-from-the-envir.patch
-    ./0002-nix-diff-for-substituteAll.patch
+    ./0001-nix-diff-for-bee-clef.patch
   ];
 
   dontBuild = true;
 
+  # NOTE we do not package the .service file, because we generate a variable number
+  # or instances from the service nix file. it also confuses users, see e.g.:
+  # https://github.com/NixOS/nixpkgs/issues/113697
   installPhase = ''
-    mkdir -p $out/bin/
     mkdir -p $out/share/bee-clef/
-    mkdir -p $out/lib/systemd/system/
-    cp packaging/bee-clef.service $out/lib/systemd/system/
     substituteAll packaging/bee-clef-service $out/share/bee-clef/bee-clef-service
     substituteAll ${./ensure-clef-account} $out/share/bee-clef/ensure-clef-account
-    substituteAll packaging/bee-clef-keys $out/bin/bee-clef-keys
     cp packaging/rules.js packaging/4byte.json $out/share/bee-clef/
-    chmod +x $out/bin/bee-clef-keys
     chmod +x $out/share/bee-clef/bee-clef-service
     chmod +x $out/share/bee-clef/ensure-clef-account
     patchShebangs $out/
diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
index b0d05d928c05..d7d05f07b7d8 100644
--- a/pkgs/applications/networking/bee/bee.nix
+++ b/pkgs/applications/networking/bee/bee.nix
@@ -1,51 +1,50 @@
-{ version ? "release", lib, fetchFromGitHub, buildGoModule, coreutils }:
+{ version ? "release", lib, fetchFromGitHub, buildGo115Module, coreutils }:
 
 let
 
   versionSpec = rec {
     unstable = rec {
       pname = "bee-unstable";
-      version = "2021-01-30";
-      rev = "824636a2c2629c329ab10275cef6a0b7395343ad";
-      goVersionString = "g" + builtins.substring 0 7 rev;     # this seems to be some kind of standard of git describe...
-      sha256 = "0ly1yqjq29arbak8lchdradf39l5bmxpbfir6ljjc7nyqdxz0sxg";
-      vendorSha256 = "sha256-w5ZijaK8Adt1ZHPMmXqRWq0v0jdprRKRu03rePtZLXA=";
+      version = "2021-06-21";
+      rev = "0c04cf56b0f7ce7d76be783d2484a5b824964b54";
+      goVersionString = "g" + builtins.substring 0 9 rev;     # this seems to be some kind of standard of git describe --tags HEAD
+      hash = "sha256:14j7s1k14k14yczyz08iv0nrfw82lbb0anxc756m1vfa15qa6kx2";
+      vendorSha256 = "sha256:1pvl88br6j26l4smm4kvi122127mna0r45hkg4ykpn902j2vwydd";
     };
     release = rec {
       pname = "bee";
-      version = "0.5.0";
-      rev = "refs/tags/v${version}";
-      sha256 = "sha256-3Oy9RhgMPRFjUs3Dj8XUhAqoxx5BTi32OiK4Y8YEG2Q=";
-      vendorSha256 = "sha256-w5ZijaK8Adt1ZHPMmXqRWq0v0jdprRKRu03rePtZLXA=";
-    };
-    "0.5.0" = release;
-    "0.4.1" = rec {
-      pname = "bee";
-      version = "0.4.1";
-      rev = "refs/tags/v${version}";
-      sha256 = "1bmgbav52pcb5p7cgq9756512fzfqhjybyr0dv538plkqx47mpv7";
-      vendorSha256 = "0j393va4jrg9q3wlc9mgkbpgnn2w2s3k2hcn8phzj8d5fl4n4v2h";
+      version = "1.0.0";
+      rev = "v${version}";
+      goCommitTime = 1624280569;   # to produce it: git show -s --format=%ct ${rev}
+      hash = "sha256:14yk5z4lnz7mw875m6y0j43frl3gy8iy43i775z1a3hpycfvqnm9";
+      vendorSha256 = "sha256:1pvl88br6j26l4smm4kvi122127mna0r45hkg4ykpn902j2vwydd";
     };
   }.${version};
 
 in
 
-buildGoModule {
+buildGo115Module {
   inherit (versionSpec) pname version vendorSha256;
 
   src = fetchFromGitHub {
     owner = "ethersphere";
     repo = "bee";
-    inherit (versionSpec) rev sha256;
+    inherit (versionSpec) rev hash;
   };
 
+  # NOTE running the tests only works using buildGo115Module and up, due to the -ldflags below
+  doCheck = false;
+
   nativeBuildInputs = [ coreutils ];
 
   subPackages = [ "cmd/bee" ];
 
   # no symbol table, no debug info, and pass the commit for the version string
-  buildFlags = lib.optionalString ( lib.hasAttr "goVersionString" versionSpec)
-    "-ldflags -s -ldflags -w -ldflags -X=github.com/ethersphere/bee.commit=${versionSpec.goVersionString}";
+  buildFlags = "-ldflags -s -ldflags -w -ldflags"
+               + lib.optionalString ( lib.hasAttr "goVersionString" versionSpec)
+                 " -X=github.com/ethersphere/bee.commit=${versionSpec.goVersionString}"
+               + lib.optionalString ( lib.hasAttr "goCommitTime" versionSpec)
+                 " -X=github.com/ethersphere/bee.commitTime=${toString versionSpec.goCommitTime}";
 
   # Mimic the bee Makefile: without disabling CGO, two (transitive and
   # unused) dependencies would fail to compile.
@@ -53,13 +52,12 @@ buildGoModule {
     export CGO_ENABLED=0
   '';
 
-  postInstall = ''
-    mkdir -p $out/lib/systemd/system
-    cp packaging/bee.service $out/lib/systemd/system/
-    cp packaging/bee-get-addr $out/bin/
-    chmod +x $out/bin/bee-get-addr
-    patchShebangs $out/bin/
-  '';
+  # NOTE upstream bee-get-addr is dealing with hardwired paths,
+  # therefore we can't use it, and we need to provide our own from the
+  # service.
+
+  # NOTE we don't package the upstream bee.service file because we
+  # generate multiple service instances.
 
   meta = with lib; {
     homepage = "https://swarm.ethereum.org/";
diff --git a/pkgs/applications/networking/bee/ensure-clef-account b/pkgs/applications/networking/bee/ensure-clef-account
index def67ff9cc33..ec05f3d6e3fd 100644
--- a/pkgs/applications/networking/bee/ensure-clef-account
+++ b/pkgs/applications/networking/bee/ensure-clef-account
@@ -10,13 +10,18 @@ set -e
 # What follows was extracted from, and should be in sync with
 # https://github.com/ethersphere/bee-clef/tree/master/packaging
 
-DATA_DIR="$1"
-CONFIG_DIR="$2"
-PASSWORD_FILE=${DATA_DIR}/password
-MASTERSEED=${DATA_DIR}/masterseed.json
+if [ -z "${DATA_DIR}" ]; then
+    DATA_DIR=/var/lib/bee-clef/
+fi
+if [ -z "${PASSWORD_FILE}" ]; then
+    PASSWORD_FILE=${DATA_DIR}/password
+fi
+if [ -z "${CONFIG_DIR}" ]; then
+    CONFIG_DIR=/etc/bee-clef/
+fi
 KEYSTORE=${DATA_DIR}/keystore
 
-echo "ensure-clef-account $DATA_DIR $CONFIG_DIR"
+echo "ensure-clef-account ${DATA_DIR} ${PASSWORD_FILE} ${CONFIG_DIR}"
 
 if ! test -f ${PASSWORD_FILE}; then
     < /dev/urandom tr -dc _A-Z-a-z-0-9 2> /dev/null | head -c32 > ${PASSWORD_FILE}
@@ -24,10 +29,10 @@ if ! test -f ${PASSWORD_FILE}; then
     echo "Initialized ${PASSWORD_FILE} from /dev/urandom"
 fi
 
-if ! test -f ${MASTERSEED}; then
+if ! test -f ${DATA_DIR}/masterseed.json; then
     parse_json() { echo $1|sed -e 's/[{}]/''/g'|sed -e 's/", "/'\",\"'/g'|sed -e 's/" ,"/'\",\"'/g'|sed -e 's/" , "/'\",\"'/g'|sed -e 's/","/'\"---SEPERATOR---\"'/g'|awk -F=':' -v RS='---SEPERATOR---' "\$1~/\"$2\"/ {print}"|sed -e "s/\"$2\"://"|tr -d "\n\t"|sed -e 's/\\"/"/g'|sed -e 's/\\\\/\\/g'|sed -e 's/^[ \t]*//g'|sed -e 's/^"//' -e 's/"$//' ; }
     SECRET=$(cat ${PASSWORD_FILE})
-    CLEF="@clefBinary@ --configdir ${DATA_DIR} --keystore ${KEYSTORE} --stdio-ui"
+    CLEF="@clefBinary@ --configdir ${DATA_DIR} --keystore ${KEYSTORE} --stdio-ui --lightkdf"
     $CLEF init >/dev/null << EOF
 $SECRET
 $SECRET
@@ -43,5 +48,5 @@ EOF
     $CLEF attest $(sha256sum ${CONFIG_DIR}/rules.js | cut -d' ' -f1 | tr -d '\n') >/dev/null << EOF
 $SECRET
 EOF
-    echo "Clef data dir initialized"
+    echo "Bee Clef data dir initialized"
 fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 204f3c8b6ef4..cb9bce24d2ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3512,7 +3512,13 @@ in
     version = "unstable";
   };
 
-  bee-clef = callPackage ../applications/networking/bee/bee-clef.nix { };
+  bee-clef = callPackage ../applications/networking/bee/bee-clef.nix {
+    version = "release";
+  };
+
+  bee-clef-unstable = bee-clef.override {
+    version = "unstable";
+  };
 
   beets = callPackage ../tools/audio/beets {
     pythonPackages = python3Packages;
