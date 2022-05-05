From: "Christian Schmid" <christian@schmid.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/snort3: init module
Date: Thu, 05 May 2022 10:47:20 +0000
Message-ID: <171645.patch.73274411f1c9@nixpkgs.nixlore.dev>
In-Reply-To: <171645@nixpkgs.nixlore.dev>
References: <171645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171645/commits/73274411f1c94af13833cb9e72de44c21569e701
X-GitHub-Login: zzschmidc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/snort3.nix  | 329 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/snort3.nix                        | 263 ++++++++++++++
 .../networking/ids/snort3/default.nix         |   2 +
 5 files changed, 596 insertions(+)
 create mode 100644 nixos/modules/services/networking/snort3.nix
 create mode 100644 nixos/tests/snort3.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cb3599589cfe..d1000f12f7c9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -926,6 +926,7 @@
   ./services/networking/snowflake-proxy.nix
   ./services/networking/smartdns.nix
   ./services/networking/smokeping.nix
+  ./services/networking/snort3.nix
   ./services/networking/softether.nix
   ./services/networking/solanum.nix
   ./services/networking/soju.nix
diff --git a/nixos/modules/services/networking/snort3.nix b/nixos/modules/services/networking/snort3.nix
new file mode 100644
index 000000000000..722e19d70019
--- /dev/null
+++ b/nixos/modules/services/networking/snort3.nix
@@ -0,0 +1,329 @@
+{ config, lib, utils, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.snort3;
+
+  makeNet = (l: if builtins.elem "any" l then "'any'" else
+  "'[[ ${removeSuffix " " (concatStringsSep " " l)} ]]'");
+
+  genericConfigDir = pkgs.runCommand "generic-snort3-config" { } ''
+    mkdir $out
+    cp ${cfg.package}/etc/snort/snort.lua $out/generic_snort.lua
+     substituteInPlace $out/generic_snort.lua \
+     --replace "HOME_NET" "--HOME_NET" \
+     --replace "EXTERNAL_NET" "--EXTERNAL_NET" \
+     --replace "include" "--include" \
+     --replace "if " "--if " --replace "end" "--end"
+  '';
+
+  generatedConfigFile = pkgs.writeText "snort.lua" ''
+    HOME_NET = ${makeNet cfg.homeNet}
+    EXTERNAL_NET = ${makeNet cfg.externalNet}
+
+    include '${cfg.package}/etc/snort/snort_defaults.lua'
+    include '${cfg.package}/etc/snort/file_magic.lua'
+    include '${genericConfigDir}/generic_snort.lua'
+
+    RULE_PATH = '${cfg.dataDir}/rules'
+    BUILTIN_RULE_PATH = '${cfg.dataDir}/builtin_rules'
+    PLUGIN_RULE_PATH = '${cfg.dataDir}/dynamic_rules'
+    WHITE_LIST_PATH = '${cfg.dataDir}/intel'
+    BLACK_LIST_PATH = '${cfg.dataDir}/intel'
+    APPID_PATH = '${cfg.dataDir}/appid'
+
+    ${cfg.extraConfigText}
+  '';
+
+  conf = (
+    if cfg.configFile == null
+    then generatedConfigFile
+    else cfg.configFile
+  );
+in
+{
+  options = {
+    services.snort3 = {
+      enable = mkEnableOption "Snort - Network intrusion prevention and detection system";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.snort3;
+        defaultText = literalExpression "pkgs.snort3";
+        description = "Package to use.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "snort3";
+        description = ''
+          User under which the service shall run after initialization.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "snort3";
+        description = ''
+          Group under which the service shall run after initialization.
+        '';
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/snort3";
+        description = ''
+          Specify the data directory of Snort used for e.g. Snort Rules.
+        '';
+      };
+
+      homeNet = mkOption {
+        type = types.listOf types.str;
+        default = [ "any" ];
+        example = literalExpression ''
+          [
+            "10.0.0.0/8"
+            "192.168.0.0/16"
+            "172.16.0.0/12"
+            "fc00::/7"
+            "fe80::/10"
+          ]
+        '';
+        description = ''
+          Specify the network addresses you are protecting before <option>services.snort3.extraConfigText</option>.
+        '';
+      };
+
+      externalNet = mkOption {
+        type = types.listOf types.str;
+        default = [ "any" ];
+        example = literalExpression ''
+          [
+            "203.0.113.0/24"
+            "2001:db8::/32"
+          ]
+        '';
+        description = ''
+          Specify external network addresses before <option>services.snort3.extraConfigText</option>.
+          Leave as "any" in most situations.
+        '';
+      };
+
+      extraConfigText = mkOption {
+        type = types.lines;
+        default = "";
+        example = literalExpression ''
+          SSH_PORTS = ' 22 2210'
+          ips =
+          {
+             enable_builtin_rules = true,
+             include = RULE_PATH .. "/snort.rules",
+             variables = default_variables
+          }
+          alert_json =
+          {
+            file = false,
+            fields = 'seconds action class dir dst_addr dst_ap dst_port eth_dst eth_len \
+            eth_src eth_type gid icmp_code icmp_id icmp_seq icmp_type iface ip_id ip_len msg mpls \
+            pkt_gen pkt_len pkt_num priority proto rev rule service sid src_addr src_ap src_port \
+            target tcp_ack tcp_flags tcp_len tcp_seq tcp_win tos ttl udp_len vlan timestamp'
+          }
+        '';
+        description = ''
+          Specify the configuration for the service when 'configFile' is not used. As long as this
+          option is empty a default template/starter configuration is loaded. To make use of Snort
+          fully it is advised to create and load your own configuration, adjusted to your needs.
+        '';
+      };
+
+      configFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Specify a configuration file that should be used. It replaces <option>services.snort3.extraConfigText</option>.
+          To make use of Snort fully it is advised to create and load your own configuration, adjusted to your needs.
+        '';
+      };
+
+      maxThreads = mkOption {
+        type = types.int;
+        default = 1;
+        example = literalExpression "2";
+        description = ''
+          Specify the maximum number of packet processing threads. Set `0` to set maxThreads equal available CPU cores.
+        '';
+      };
+
+      netInterfaces = mkOption {
+        type = types.listOf types.str;
+        default = [ "eth0" ];
+        example = literalExpression ''
+          [ "eth0" "eth1" ]
+        '';
+        description = ''
+          Specify the network interfaces for Snort to use. Further examples: [ "eth0:eth1" ] (afpacket/inline),
+          [ "42" ] (nfqueue/inline).
+        '';
+      };
+
+      daqType = mkOption {
+        type = types.enum [
+          "afpacket"
+          "bpf"
+          "dump"
+          "fst"
+          "nfq"
+          "pcap"
+          "savefile"
+          "trace"
+        ];
+        default = "afpacket";
+        description = ''
+          Specify the packet acquisition module type.
+        '';
+      };
+
+      daqMode = mkOption {
+        type = types.enum [
+          "inline"
+          "passive"
+          "read-file"
+        ];
+        default = "passive";
+        description = ''
+          Specify the DAQ module operating mode.
+        '';
+      };
+
+      daqVars = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = literalExpression ''
+          [
+            "buffer_size_mb=512"
+            "fanout_type=hash"
+          ]
+        '';
+        description = ''
+          Specify extra DAQ configuration variables.
+        '';
+      };
+
+      extraFlags = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = literalExpression ''
+          [
+            "-s 65535"
+            "-k none"
+            "-M"
+            "-A alert_json"
+            "-U"
+            "-y"
+          ]
+        '';
+        description = ''
+          Specify a list of additional command line flags.
+        '';
+      };
+
+    };
+  };
+
+  config = mkIf config.services.snort3.enable {
+    users.users."${cfg.user}" = {
+      description = "Snort Service User";
+      group = "${cfg.group}";
+      isSystemUser = true;
+      home = cfg.dataDir;
+      createHome = true;
+    };
+
+    users.groups."${cfg.group}" = { };
+
+    systemd.services.snort3 = {
+      description = "Snort - Network intrusion prevention and detection system";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig =
+        let
+          cmd = "${cfg.package}/bin/snort";
+
+          netInterfaces = lists.map (i: "-i " + i) cfg.netInterfaces;
+          daqVariables = lists.map (v: "--daq-var " + v) cfg.daqVars;
+
+          cmdArgs = builtins.replaceStrings [ "\"" ] [ "" ] (utils.escapeSystemdExecArgs (
+            [
+              "-c ${conf}"
+            ]
+            ++ optional (cfg.daqType != "nfq") "-u ${cfg.user}"
+            ++ optional (cfg.daqType != "nfq") "-g ${cfg.group}"
+            ++ cfg.extraFlags
+
+            ++ netInterfaces
+            ++ [
+              "-z ${toString cfg.maxThreads}"
+
+              "--daq ${cfg.daqType}"
+              "--daq-mode ${cfg.daqMode}"
+            ]
+            ++ daqVariables
+          ));
+        in
+        {
+          Restart = "on-failure";
+          TimeoutStartSec = "600";
+
+          User = cfg.user;
+          Group = cfg.group;
+
+          WorkingDirectory = cfg.dataDir;
+
+          ExecStartPre =
+            let
+              prepareScript = pkgs.writers.writeBash "snort-pre-start-prepare.sh" ''
+                ${pkgs.coreutils}/bin/mkdir -p {rules,builtin_rules,dynamic_rules,appid,intel}
+                ${pkgs.coreutils}/bin/touch rules/snort.rules
+              '';
+            in
+            [
+              prepareScript
+              "+${cmd} ${cmdArgs} -T"
+            ];
+
+          ExecStart = "+${cmd} ${cmdArgs}";
+
+          ExecReload = "+${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+
+          AmbientCapabilities = [ "CAP_NET_ADMIN" "CAP_NET_RAW" "CAP_IPC_LOCK" ];
+          CapabilityBoundingSet = [ "CAP_NET_ADMIN" "CAP_NET_RAW" "CAP_IPC_LOCK" ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "full";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_NETLINK" "AF_UNIX" ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          MemoryDenyWriteExecute = false;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [ "@system-service" "@network-io" "~@privileged" "~@resources" ];
+          UMask = "0027";
+        };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e3c699dfd0c9..b805cdc79ac1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -517,6 +517,7 @@ in {
   smokeping = handleTest ./smokeping.nix {};
   snapcast = handleTest ./snapcast.nix {};
   snapper = handleTest ./snapper.nix {};
+  snort3 = handleTest ./snort3.nix {};
   soapui = handleTest ./soapui.nix {};
   sogo = handleTest ./sogo.nix {};
   solanum = handleTest ./solanum.nix {};
diff --git a/nixos/tests/snort3.nix b/nixos/tests/snort3.nix
new file mode 100644
index 000000000000..6dfeafb8fd8b
--- /dev/null
+++ b/nixos/tests/snort3.nix
@@ -0,0 +1,263 @@
+import ./make-test-python.nix
+  (
+    { lib, pkgs, ... }:
+    {
+      name = "snort3";
+
+      meta = with lib.maintainers; {
+        maintainers = [ zzschmidc ];
+      };
+
+      # Test scenarios:
+      #   1. Snort as IDS to detect on ICMP packets to the 'homeNet'. Only alert on ICMP packets.
+      #   2. Snort as IPS to detect and reject ICMP packets to the 'homeNet'. Alert and reject packets.
+
+      nodes = {
+        client1 = {
+          # WAN
+          virtualisation.vlans = [ 1 ];
+
+          networking = {
+            useDHCP = false;
+            firewall.enable = false;
+            interfaces.eth1 = {
+              ipv4.addresses = lib.mkForce [ ];
+              ipv6.addresses = lib.mkForce [
+                { address = "2001:db8:0:a::2"; prefixLength = 64; }
+              ];
+            };
+            defaultGateway6 = {
+              address = "2001:db8:0:a::1";
+              interface = "eth1";
+            };
+          };
+        };
+
+        client2 = {
+          # LAN
+          virtualisation.vlans = [ 2 ];
+
+          networking = {
+            useDHCP = false;
+            firewall.enable = false;
+            interfaces.eth1 = {
+              ipv4.addresses = lib.mkForce [ ];
+              ipv6.addresses = lib.mkForce [
+                { address = "2001:db8:0:b::2"; prefixLength = 64; }
+              ];
+            };
+            defaultGateway6 = {
+              address = "2001:db8:0:b::1";
+              interface = "eth1";
+            };
+          };
+        };
+
+        gateway = { lib, ... }:
+          let
+            extraFlags = [ "-s 65535" "-k none" "-M" "-A alert_fast" "--warn-all" ];
+
+            extraConfigText = {
+              passiveMode = ''
+                ips =
+                {
+                  enable_builtin_rules = false,
+                  include = RULE_PATH .. "/snort.rules",
+                  variables = default_variables
+                }
+              '';
+              inlineMode = ''
+                ips =
+                {
+                  mode = inline,
+                  enable_builtin_rules = false,
+                  include = RULE_PATH .. "/snort.rules",
+                  variables = default_variables
+                }
+              '';
+              default = ''
+                alert_fast = { file = false, packet = false }
+                -- packet_tracer = { enable = true }
+              '';
+            };
+          in
+          {
+            virtualisation.vlans = [ 1 2 ];
+
+            boot.kernel.sysctl = {
+              "net.ipv6.conf.all.forwarding" = 1;
+            };
+
+            networking = {
+              useDHCP = false;
+              firewall.enable = false;
+              interfaces.eth1 = {
+                # WAN
+                ipv4.addresses = lib.mkForce [ ];
+                ipv6.addresses = lib.mkForce [
+                  { address = "2001:db8:0:a::1"; prefixLength = 64; }
+                ];
+              };
+              interfaces.eth2 = {
+                # LAN
+                ipv4.addresses = lib.mkForce [ ];
+                ipv6.addresses = lib.mkForce [
+                  { address = "2001:db8:0:b::1"; prefixLength = 64; }
+                ];
+              };
+            };
+
+            services.snort3 = {
+              enable = false; # start disabled
+              dataDir = "/var/lib/snort3";
+
+              # We protect 'client2' via eth2 (LAN)
+              homeNet = [ "2001:db8:0:b::2/128" ];
+
+              netInterfaces = [ "eth1" ]; # WAN interface
+            };
+
+            # Override to conduct the 1st test in 'passive' mode.
+            specialisation.passiveMode.configuration = {
+              services.snort3 = lib.mapAttrs (lib.const lib.mkForce) {
+                enable = true;
+                inherit extraFlags;
+                daqType = "afpacket";
+                daqMode = "passive";
+                extraConfigText = ''
+                  ${extraConfigText.passiveMode}
+                  ${extraConfigText.default}
+                '';
+              };
+            };
+
+            # Override to conduct the 2nd test in 'inline' mode.
+            specialisation.inlineMode.configuration = {
+              services.snort3 = lib.mapAttrs (lib.const lib.mkForce) {
+                enable = true;
+                extraFlags = (extraFlags ++ [ "-Q" ]);
+                daqType = "nfq";
+                daqMode = "inline";
+                daqVars = [ "buffer_size_mb=128" ];
+                netInterfaces = [ "42" ]; # no iface, but nfqueue
+                extraConfigText = ''
+                  ${extraConfigText.inlineMode}
+                  ${extraConfigText.default}
+                '';
+              };
+
+              networking.firewall = lib.mkForce {
+                enable = true;
+                extraCommands = ''
+                  # Pass traffic if Snort is not listing to NFQ by 'queue-bypass'.
+                  ip6tables -I FORWARD -i eth1 -o eth2 -j NFQUEUE --queue-num 42 --queue-bypass
+                '';
+              };
+            };
+          };
+      };
+
+      testScript = { nodes, ... }:
+        let
+          passiveModeSystem = "${nodes.gateway.config.system.build.toplevel}/specialisation/passiveMode";
+          inlineModeSystem = "${nodes.gateway.config.system.build.toplevel}/specialisation/inlineMode";
+
+          snortRulesFile = pkgs.writeText "snort.rules" ''
+            alert icmp $EXTERNAL_NET any -> $HOME_NET any ( msg:"PROTOCOL-ICMP ICMPv6 Echo Request"; icode:0; itype:128; classtype:icmp-event; sid:4000001; rev:1; )
+          '';
+        in
+        ''
+          start_all()
+
+          with subtest("Wait for networking to be configured"):
+            gateway.wait_for_unit("network.target")
+            client1.wait_for_unit("network.target")
+            client2.wait_for_unit("network.target")
+
+            # Print diagnostic information
+            client1.succeed("ip -6 addr >&2 && ip -6 route >&2")
+            client2.succeed("ip -6 addr >&2 && ip -6 route >&2")
+
+            with subtest("Verify that networking works as configured"):
+              # The connection goes via 'gateway'.
+              client1.wait_until_succeeds("ping -6 -c 1 2001:db8:0:b::2 >&2")
+              client2.wait_until_succeeds("ping -6 -c 1 2001:db8:0:a::2 >&2")
+
+          #
+          # Test 1.
+          #
+
+          with subtest("Snort - Start in 'passive' mode"):
+            gateway.succeed("${passiveModeSystem}/bin/switch-to-configuration test >&2")
+            gateway.wait_for_unit("snort3")
+
+            with subtest("Snort - Service is running"):
+              gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'successfully validated'")
+              gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'afpacket DAQ configured to passive'")
+
+              with subtest("Snort - Custom logger is loaded"):
+                gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'alert_fast'")
+
+              with subtest("Snort - No rules are present"):
+                gateway.wait_until_fails("journalctl -u snort3 -e | grep -q -i 'text rules: 1'")
+
+              with subtest("Snort - Add rules to the configuration"):
+                gateway.succeed("cp ${snortRulesFile} /var/lib/snort3/rules/snort.rules")
+                gateway.succeed("cat /var/lib/snort3/rules/snort.rules >&2")
+
+                ## Test service 'reload'
+                with subtest("Snort - Service is reloaded"):
+                  gateway.systemctl("reload snort3")
+                  gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'reload complete'")
+
+                with subtest("Snort - Rules are loaded"):
+                  gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'text rules: 1'")
+
+            ## Detection => alert on packets
+            with subtest("Snort - Detection and alerting works"):
+              client1.succeed("ping -6 -c 5 2001:db8:0:b::2 >&2")
+              gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i '4000001'")
+
+          ## Test service 'stop'
+          with subtest("Snort - Service is stopped"):
+            gateway.systemctl("stop snort3")
+            gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'Snort exiting'")
+
+          #
+          # Test 2.
+          #
+
+          # The rules need to be adjusted to 'reject' packets based on them
+          gateway.succeed("sed -i 's/alert/reject/' /var/lib/snort3/rules/snort.rules")
+          gateway.succeed("cat /var/lib/snort3/rules/snort.rules >&2")
+
+          with subtest("Snort - Start in 'inline' mode"):
+            gateway.succeed("${inlineModeSystem}/bin/switch-to-configuration test >&2")
+            gateway.wait_for_unit("snort3")
+            gateway.wait_for_unit("firewall")
+
+            # Print diagnostic information
+            gateway.succeed("ip6tables -L >&2")
+
+            with subtest("Snort - Service is running"):
+              gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'successfully validated'")
+              gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'nfq DAQ configured to inline'")
+
+              with subtest("Snort - Rules are loaded"):
+                gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'text rules: 1'")
+
+              with subtest("Snort - Custom logger is loaded"):
+                gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'alert_fast'")
+
+            ## Prevention => reject packets
+            with subtest("Snort - Detection and rejection works"):
+              client1.fail("ping -6 -c 5 2001:db8:0:b::2 >&2")
+              gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i '4000001'")
+
+          ## Test service 'stop'
+          with subtest("Snort - Service is stopped"):
+            gateway.systemctl("stop snort3")
+            gateway.wait_until_succeeds("journalctl -u snort3 -e | grep -q -i 'Snort exiting'")
+        '';
+    }
+  )
diff --git a/pkgs/applications/networking/ids/snort3/default.nix b/pkgs/applications/networking/ids/snort3/default.nix
index 3f1ee7d2b02a..19e139671562 100644
--- a/pkgs/applications/networking/ids/snort3/default.nix
+++ b/pkgs/applications/networking/ids/snort3/default.nix
@@ -12,6 +12,7 @@
 , writeScript
 , runCommand
 , snort3
+, nixosTests
 
 , doCheck ? false # tests fail
 
@@ -121,6 +122,7 @@ clangStdenv.mkDerivation {
       update-source-version "${pname}" "$version"
     '';
     tests = {
+      module = nixosTests.snort3;
       # tests fail
       #unitTests = runCommand "${pname}-unit-tests" { } ''
       #  ${snort3}/bin/snort --catch-test all
