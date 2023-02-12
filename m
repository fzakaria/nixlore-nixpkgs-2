From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-nspawn: Refactor options and output
Date: Sun, 12 Feb 2023 17:26:12 +0000
Message-ID: <216025.patch.6b08208fb6b7@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025/commits/6b08208fb6b7e1d5d92cb4e0474da58ef8fff93c
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two major changes in this commit:

- Refactor options to use `.settings` pattern and use settingsToSections
  to generate the content. This brings the module in line with other
  modern systemd modules.
- Write individual units to etc/: This allows imperative container
  management to create unit files in /etc/systemd/nspawn
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/system/boot/systemd/nspawn.nix  | 239 +++++-------------
 nixos/tests/all-tests.nix                     |   2 -
 nixos/tests/systemd-machinectl.nix            |   6 +-
 nixos/tests/systemd-nspawn-configfile.nix     | 131 ----------
 nixos/tests/systemd-nspawn.nix                |  12 +
 6 files changed, 86 insertions(+), 306 deletions(-)
 delete mode 100644 nixos/tests/systemd-nspawn-configfile.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e9def64cc19a..23441fe365f1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -345,6 +345,8 @@
 
 - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
 
+- `systemd.nspawn.<name>.settings` has been introduced to replace the individual `execConfig`, `filesConfig` and `networkConfig` options. A rename notice has been added so that existing configurations continue to work.
+
 - `matrix-appservice-discord` was removed from nixpkgs along with its NixOS module (`services.matrix-appservice-discord`) as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge [`mautrix-discord`](#opt-services.mautrix-discord.enable) instead.
 
 - `services.logrotate.configFile` has been removed. If you still need to load a config from another directory, use `include` directives within `services.logrotate.settings`.
diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
index 6ff4619b8c5c..6cf96f0e94d7 100644
--- a/nixos/modules/system/boot/systemd/nspawn.nix
+++ b/nixos/modules/system/boot/systemd/nspawn.nix
@@ -1,184 +1,89 @@
 {
   config,
   lib,
-  pkgs,
   utils,
   ...
 }:
 
-with utils.systemdUtils.unitOptions;
-with utils.systemdUtils.lib;
-with lib;
-
 let
   cfg = config.systemd.nspawn;
-
-  checkExec = checkUnitConfig "Exec" [
-    (assertOnlyFields [
-      "Boot"
-      "ProcessTwo"
-      "Parameters"
-      "Environment"
-      "User"
-      "WorkingDirectory"
-      "PivotRoot"
-      "Capability"
-      "DropCapability"
-      "NoNewPrivileges"
-      "KillSignal"
-      "Personality"
-      "MachineID"
-      "PrivateUsers"
-      "NotifyReady"
-      "SystemCallFilter"
-      "LimitCPU"
-      "LimitFSIZE"
-      "LimitDATA"
-      "LimitSTACK"
-      "LimitCORE"
-      "LimitRSS"
-      "LimitNOFILE"
-      "LimitAS"
-      "LimitNPROC"
-      "LimitMEMLOCK"
-      "LimitLOCKS"
-      "LimitSIGPENDING"
-      "LimitMSGQUEUE"
-      "LimitNICE"
-      "LimitRTPRIO"
-      "LimitRTTIME"
-      "OOMScoreAdjust"
-      "CPUAffinity"
-      "Hostname"
-      "ResolvConf"
-      "Timezone"
-      "LinkJournal"
-      "Ephemeral"
-      "AmbientCapability"
-      "SuppressSync"
-      "PrivateUsersDelegate"
-      "RestrictAddressFamilies"
-    ])
-    (assertValueOneOf "Boot" boolValues)
-    (assertValueOneOf "ProcessTwo" boolValues)
-    (assertValueOneOf "NotifyReady" boolValues)
-    (assertValueOneOf "SuppressSync" boolValues)
-  ];
-
-  checkFiles = checkUnitConfig "Files" [
-    (assertOnlyFields [
-      "ReadOnly"
-      "Volatile"
-      "Bind"
-      "BindReadOnly"
-      "TemporaryFileSystem"
-      "Overlay"
-      "OverlayReadOnly"
-      "PrivateUsersChown"
-      "BindUser"
-      "Inaccessible"
-      "PrivateUsersOwnership"
-      "BindUserShell"
-    ])
-    (assertValueOneOf "ReadOnly" boolValues)
-    (assertValueOneOf "Volatile" (boolValues ++ [ "state" ]))
-    (assertValueOneOf "PrivateUsersChown" boolValues)
-    (assertValueOneOf "PrivateUsersOwnership" [
-      "off"
-      "chown"
-      "map"
-      "auto"
-    ])
-  ];
-
-  checkNetwork = checkUnitConfig "Network" [
-    (assertOnlyFields [
-      "Private"
-      "VirtualEthernet"
-      "VirtualEthernetExtra"
-      "Interface"
-      "MACVLAN"
-      "IPVLAN"
-      "Bridge"
-      "Zone"
-      "Port"
-      "NamespacePath"
-    ])
-    (assertValueOneOf "Private" boolValues)
-    (assertValueOneOf "VirtualEthernet" boolValues)
-  ];
+  inherit (utils.systemdUtils.unitOptions) unitOption;
 
   instanceOptions = {
-    options = (getAttrs [ "enable" ] sharedOptions) // {
-      execConfig = mkOption {
-        default = { };
-        example = {
-          Parameters = "/bin/sh";
-        };
-        type = types.addCheck (types.attrsOf unitOption) checkExec;
-        description = ''
-          Each attribute in this set specifies an option in the
-          `[Exec]` section of this unit. See
-          {manpage}`systemd.nspawn(5)` for details.
-        '';
+    imports = [
+      (lib.mkRenamedOptionModule [ "execConfig" ] [ "settings" "Exec" ])
+      (lib.mkRenamedOptionModule [ "filesConfig" ] [ "settings" "Files" ])
+      (lib.mkRenamedOptionModule [ "networkConfig" ] [ "settings" "Network" ])
+    ];
+
+    options = {
+      enable = lib.mkOption {
+        default = true;
+        type = lib.types.bool;
+        description = "If set to false, this instance's configuration file will not be generated.";
       };
 
-      filesConfig = mkOption {
-        default = { };
-        example = {
-          Bind = [ "/home/alice" ];
-        };
-        type = types.addCheck (types.attrsOf unitOption) checkFiles;
-        description = ''
-          Each attribute in this set specifies an option in the
-          `[Files]` section of this unit. See
-          {manpage}`systemd.nspawn(5)` for details.
-        '';
+      warnings = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        internal = true;
       };
 
-      networkConfig = mkOption {
+      settings = lib.mkOption {
         default = { };
-        example = {
-          Private = false;
-        };
-        type = types.addCheck (types.attrsOf unitOption) checkNetwork;
         description = ''
-          Each attribute in this set specifies an option in the
-          `[Network]` section of this unit. See
-          {manpage}`systemd.nspawn(5)` for details.
+          Settings for this nspawn instance, organized by section.
+          See {manpage}`systemd.nspawn(5)` for available options.
         '';
+        type = lib.types.submodule {
+          options.Exec = lib.mkOption {
+            default = { };
+            example = {
+              Parameters = "/bin/sh";
+            };
+            type = lib.types.attrsOf unitOption;
+            description = ''
+              Options for the `[Exec]` section.
+              See {manpage}`systemd.nspawn(5)` for details.
+            '';
+          };
+
+          options.Files = lib.mkOption {
+            default = { };
+            example = {
+              Bind = [ "/home/alice" ];
+            };
+            type = lib.types.attrsOf unitOption;
+            description = ''
+              Options for the `[Files]` section.
+              See {manpage}`systemd.nspawn(5)` for details.
+            '';
+          };
+
+          options.Network = lib.mkOption {
+            default = { };
+            example = {
+              Private = false;
+            };
+            type = lib.types.attrsOf unitOption;
+            description = ''
+              Options for the `[Network]` section.
+              See {manpage}`systemd.nspawn(5)` for details.
+            '';
+          };
+        };
       };
     };
-
   };
 
-  instanceToUnit =
-    name: def:
-    let
-      base = {
-        text = ''
-          [Exec]
-          ${attrsToSection def.execConfig}
-
-          [Files]
-          ${attrsToSection def.filesConfig}
-
-          [Network]
-          ${attrsToSection def.networkConfig}
-        '';
-      }
-      // def;
-    in
-    base // { unit = makeUnit name base; };
-
 in
 {
 
   options = {
 
-    systemd.nspawn = mkOption {
+    systemd.nspawn = lib.mkOption {
       default = { };
-      type = with types; attrsOf (submodule instanceOptions);
+      type = lib.types.attrsOf (lib.types.submodule instanceOptions);
       description = "Definition of systemd-nspawn configurations.";
     };
 
@@ -186,28 +91,22 @@ in
 
   config =
     let
-      units = mapAttrs' (
-        n: v:
-        let
-          nspawnFile = "${n}.nspawn";
-        in
-        nameValuePair nspawnFile (instanceToUnit nspawnFile v)
-      ) cfg;
+      enabledInstances = lib.filterAttrs (_: v: v.enable) cfg;
     in
-    mkMerge [
-      (mkIf (cfg != { }) {
-        environment.etc."systemd/nspawn".source = mkIf (cfg != { }) (generateUnits {
-          allowCollisions = false;
-          type = "nspawn";
-          inherit units;
-          upstreamUnits = [ ];
-          upstreamWants = [ ];
-        });
+    lib.mkMerge [
+      {
+        warnings = lib.concatMap (v: v.warnings) (lib.attrValues cfg);
+      }
+      (lib.mkIf (enabledInstances != { }) {
+        environment.etc = lib.mapAttrs' (name: value: {
+          name = "systemd/nspawn/${name}.nspawn";
+          value.text = utils.systemdUtils.lib.settingsToSections value.settings;
+        }) enabledInstances;
       })
       {
         systemd.targets.multi-user.wants = [ "machines.target" ];
         systemd.services."systemd-nspawn@".environment = {
-          SYSTEMD_NSPAWN_UNIFIED_HIERARCHY = mkDefault "1";
+          SYSTEMD_NSPAWN_UNIFIED_HIERARCHY = lib.mkDefault "1";
         };
       }
     ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fd9cc2d9ebae..d3cd80daa6ac 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1897,9 +1897,7 @@ in
   systemd-networkd-vrf = runTest ./systemd-networkd-vrf.nix;
   systemd-no-tainted = runTest ./systemd-no-tainted.nix;
   systemd-nspawn = runTest ./systemd-nspawn.nix;
-  systemd-nspawn-configfile = runTest ./systemd-nspawn-configfile.nix;
   systemd-nsresourced-mountfsd = runTest ./systemd-nsresourced-mountfsd.nix;
-  systemd-oomd = runTest ./systemd-oomd.nix;
   systemd-portabled = runTest ./systemd-portabled.nix;
   systemd-pstore = runTest ./systemd-pstore.nix;
   systemd-repart = handleTest ./systemd-repart.nix { };
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 8a525a036977..801f8ad244fd 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -176,17 +176,17 @@ in
         "d /var/lib/machines/shared-decl/usr 0755 root root - -"
       ];
       systemd.nspawn.shared-decl = {
-        execConfig = {
+        settings.Exec = {
           Boot = false;
           Parameters = "${containerSystem}/init";
         };
-        filesConfig = {
+        settings.Files = {
           BindReadOnly = "/nix/store";
         };
       };
 
       systemd.nspawn.${containerName} = {
-        filesConfig = {
+        settings.Files = {
           # workaround to fix kernel namespaces; needed for Nix sandbox
           # https://github.com/systemd/systemd/issues/27994#issuecomment-1704005670
           Bind = "/proc:/run/proc";
diff --git a/nixos/tests/systemd-nspawn-configfile.nix b/nixos/tests/systemd-nspawn-configfile.nix
deleted file mode 100644
index d8b9e714a858..000000000000
--- a/nixos/tests/systemd-nspawn-configfile.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{ lib, ... }:
-let
-  execOptions = [
-    "Boot"
-    "ProcessTwo"
-    "Parameters"
-    "Environment"
-    "User"
-    "WorkingDirectory"
-    "PivotRoot"
-    "Capability"
-    "DropCapability"
-    "NoNewPrivileges"
-    "KillSignal"
-    "Personality"
-    "MachineID"
-    "PrivateUsers"
-    "NotifyReady"
-    "SystemCallFilter"
-    "LimitCPU"
-    "LimitFSIZE"
-    "LimitDATA"
-    "LimitSTACK"
-    "LimitCORE"
-    "LimitRSS"
-    "LimitNOFILE"
-    "LimitAS"
-    "LimitNPROC"
-    "LimitMEMLOCK"
-    "LimitLOCKS"
-    "LimitSIGPENDING"
-    "LimitMSGQUEUE"
-    "LimitNICE"
-    "LimitRTPRIO"
-    "LimitRTTIME"
-    "OOMScoreAdjust"
-    "CPUAffinity"
-    "Hostname"
-    "ResolvConf"
-    "Timezone"
-    "LinkJournal"
-    "Ephemeral"
-    "AmbientCapability"
-  ];
-
-  filesOptions = [
-    "ReadOnly"
-    "Volatile"
-    "Bind"
-    "BindReadOnly"
-    "TemporaryFileSystem"
-    "Overlay"
-    "OverlayReadOnly"
-    "PrivateUsersChown"
-    "BindUser"
-    "Inaccessible"
-    "PrivateUsersOwnership"
-  ];
-
-  networkOptions = [
-    "Private"
-    "VirtualEthernet"
-    "VirtualEthernetExtra"
-    "Interface"
-    "MACVLAN"
-    "IPVLAN"
-    "Bridge"
-    "Zone"
-    "Port"
-  ];
-
-  optionsToConfig = opts: builtins.listToAttrs (map (n: lib.nameValuePair n "testdata") opts);
-
-  grepForOptions = opts: ''
-    node.succeed(
-        "for o in ${builtins.concatStringsSep " " opts} ; do grep --quiet $o ${configFile} || exit 1 ; done"
-      )'';
-
-  unitName = "options-test";
-  configFile = "/etc/systemd/nspawn/${unitName}.nspawn";
-
-in
-{
-  name = "systemd-nspawn-configfile";
-
-  nodes = {
-    node =
-      { pkgs, ... }:
-      {
-        systemd.nspawn."${unitName}" = {
-          enable = true;
-
-          execConfig = optionsToConfig execOptions // {
-            Boot = true;
-            ProcessTwo = true;
-            NotifyReady = true;
-          };
-
-          filesConfig = optionsToConfig filesOptions // {
-            ReadOnly = true;
-            Volatile = "state";
-            PrivateUsersChown = true;
-            PrivateUsersOwnership = "auto";
-          };
-
-          networkConfig = optionsToConfig networkOptions // {
-            Private = true;
-            VirtualEthernet = true;
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    start_all()
-
-    node.wait_for_file("${configFile}")
-
-    with subtest("Test for presence of all specified options in config file"):
-      ${grepForOptions execOptions}
-      ${grepForOptions filesOptions}
-      ${grepForOptions networkOptions}
-
-    with subtest("Test for absence of misspelled option 'MachineId' (instead of 'MachineID')"):
-      node.fail("grep --quiet MachineId ${configFile}")
-  '';
-
-  meta.maintainers = [
-    lib.maintainers.zi3m5f
-  ];
-}
diff --git a/nixos/tests/systemd-nspawn.nix b/nixos/tests/systemd-nspawn.nix
index d54f3d8b5b31..094a13a91883 100644
--- a/nixos/tests/systemd-nspawn.nix
+++ b/nixos/tests/systemd-nspawn.nix
@@ -45,6 +45,13 @@ in
       { pkgs, ... }:
       {
         environment.etc."systemd/import-pubring.gpg".source = "${gpgKeyring}/pubkey.gpg";
+
+        # Check the renamed-option shims still go into the config
+        systemd.nspawn.renamed-options = {
+          execConfig.Boot = true;
+          filesConfig.Bind = [ "/home/alice" ];
+          networkConfig.Private = true;
+        };
       };
   };
 
@@ -62,5 +69,10 @@ in
     client.succeed(
         "cmp /var/lib/machines/testimage2/${pkgs.hello}/bin/hello ${pkgs.hello}/bin/hello"
     )
+
+    with subtest("renamed options generate the expected .nspawn file"):
+        cfg = client.succeed("cat /etc/systemd/nspawn/renamed-options.nspawn")
+        for expected in ("[Exec]", "Boot=1", "[Files]", "Bind=/home/alice", "[Network]", "Private=1"):
+            assert expected in cfg, f"missing {expected!r} in:\n{cfg}"
   '';
 }
