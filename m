From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/79] nixos/containers-next: initialize first draft for new NixOS containers w/networkd
Date: Tue, 05 Oct 2021 19:46:27 +0000
Message-ID: <140669.patch.80045ced3046@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/80045ced304624f026f2f693ddcc8f78e4f4a4ce
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first batch of changes for a new container-module replacing
the current `nixos-container`-subsystem in the longterm.

The state in here is still strongly inspired by the
`containers`[1]-module to declare declarative nspawn-instances by using
NixOS config for the host and the container itself.

For now, this module uses the tentative namespace `nixos.containers',
but that's subject to change.

This new module will also contain the following key-differences:

* Rather than writing a big abstraction-layer on top, we'll rely on
  `.nspawn`-units[2]. This has the benefits that (1) we can stop adding
  options for each new nspawn-feature (such as MACVLANs, ephemeral
  instances, etc.) because it can be directly written into the
  `.nspawn`-unit using the module system like

      systemd.nspawn.foo.filesConfig = {
        BindReadOnly = /* ... */
      };

  Also, administrators don't need to learn too much about our
  abstractions, they only need to know a few basics about the
  module-system and how to write systemd units.

* This feature strictly enforces `systemd-networkd` on both the
  container & the host. It can be turned off for containers in the
  host-namespace without a private network though.

  The reason for this is that the current `nixos-container`
  implementation has the long-standing bug that the container's uplink
  is broken *until* the container has booted since the host-side of the
  veth-pair is configured in `ExecStartPost=`[3]. This is, because
  there's no proper way to take care of it in an earlier stage since
  `systemd-nspawn` creates the interface itself.

  This has e.g. the implication that services inside the container
  wrongly assume that they connect to e.g. an external database via
  network (since `network{,-online}.target` was reached), however this
  is not the case due to the unconfigured host-side veth interface.

  However, when using `systemd-networkd(8)` on both sides, this is not
  the case anymore since systemd will automatially take care of
  configuring the network correctly when an nspawn unit starts and
  `networkd` is active.

Apart from a basic draft, this also contains support for RFC1918
IPv4-addresses configured via DHCP and ULA-IPv6 addresses configured via
SLAAC and `radvd(8)` including support for ephemeral containers.

Further additions such as a better config-activation mechanism
and a tool to manage containers imperatively will follow.

[1] https://nixos.org/manual/nixos/stable/options.html#opt-containers
[2] https://www.freedesktop.org/software/systemd/man/systemd.nspawn.html#
[3] https://github.com/NixOS/nixpkgs/blob/8b0f315b7691adcee291b2ff139a1beed7c50d94/nixos/modules/virtualisation/nixos-containers.nix#L189-L240
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/system/boot/systemd-nspawn.nix  |   4 +-
 .../virtualisation/containers-next.nix        | 389 ++++++++++++++++++
 nixos/tests/containers-next.nix               |  43 ++
 4 files changed, 435 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/virtualisation/containers-next.nix
 create mode 100644 nixos/tests/containers-next.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 73a61c4ca0e7..5174896ddc15 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1180,6 +1180,7 @@
   ./virtualisation/container-config.nix
   ./virtualisation/containerd.nix
   ./virtualisation/containers.nix
+  ./virtualisation/containers-next.nix
   ./virtualisation/nixos-containers.nix
   ./virtualisation/oci-containers.nix
   ./virtualisation/cri-o.nix
diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index f270509201b9..7360ee8e66af 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -16,7 +16,7 @@ let
       "LimitNOFILE" "LimitAS" "LimitNPROC" "LimitMEMLOCK" "LimitLOCKS"
       "LimitSIGPENDING" "LimitMSGQUEUE" "LimitNICE" "LimitRTPRIO" "LimitRTTIME"
       "OOMScoreAdjust" "CPUAffinity" "Hostname" "ResolvConf" "Timezone"
-      "LinkJournal"
+      "LinkJournal" "Ephemeral"
     ])
     (assertValueOneOf "Boot" boolValues)
     (assertValueOneOf "ProcessTwo" boolValues)
@@ -156,7 +156,7 @@ in {
           systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [
             ""  # deliberately empty. signals systemd to override the ExecStart
             # Only difference between upstream is that we do not pass the -U flag
-            "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"
+            "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --network-veth --settings=override --machine=%i"
           ];
         }
       ];
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
new file mode 100644
index 000000000000..fa026bb579c3
--- /dev/null
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -0,0 +1,389 @@
+{ pkgs, lib, config, ... }:
+
+with lib;
+
+# TODO
+# * general networking (imperative)
+# * DNS
+#   * DHCP setzt Records
+# * MACVLAN
+# * Isolation
+# * Migration
+# * rootfs
+
+let
+  cfg = config.nixos.containers.instances;
+
+  yesNo = x: if x then "yes" else "no";
+  ifacePrefix = type: if type == "veth" then "ve" else "vz";
+
+  dynamicAddrsDisabled = inst:
+    inst.network == null || inst.network.v4.addrPool == [] && inst.network.v6.addrPool == [];
+
+  mkRadvdSection = type: name: v6Pool:
+    assert elem type [ "veth" "zone" ];
+    ''
+      interface ${ifacePrefix type}-${name} {
+        AdvSendAdvert on;
+        ${flip concatMapStrings v6Pool (x: ''
+          prefix ${x} {
+            AdvOnLink on;
+            AdvAutonomous on;
+          };
+        '')}
+      };
+    '';
+
+  mkMatchCfg = type: name:
+    assert elem type [ "veth" "zone" ]; {
+      Name = "${ifacePrefix type}-${name}";
+      Driver = if type == "veth" then "veth" else "bridge";
+    };
+
+  mkNetworkCfg = dhcp: nat: {
+    LinkLocalAddressing = "yes";
+    DHCPServer = yesNo dhcp;
+    IPMasquerade = yesNo nat;
+    IPForward = "yes";
+    LLDP = "yes";
+    EmitLLDP = "customer-bridge";
+    IPv6AcceptRA = "no";
+  };
+
+  recUpdate3 = a: b: c:
+    recursiveUpdate a (recursiveUpdate b c);
+
+  mkStaticNetOpts = v:
+    assert elem v [ 4 6 ]; {
+      "v${toString v}".static = {
+        hostAddresses = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          example = literalExample (
+            if v == 4 then ''[ "10.151.1.1/24" ]''
+            else ''[ "fd23::/64" ]''
+          );
+          description = ''
+            Address of the container on the host-side, i.e. the
+            subnet and address assigned to <literal>ve-&lt;name&gt;</literal>.
+          '';
+        };
+        containerPool = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          example = literalExample (
+            if v == 4 then ''[ "10.151.1.2/24" ]''
+            else ''[ "fd23::2/64" ]''
+          );
+
+          description = ''
+            Addresses to be assigned to the container, i.e. the
+            subnet and address assigned to the <literal>host0</literal>-interface.
+          '';
+        };
+      };
+    };
+
+  mkNetworkingOpts = type:
+    let
+      mkIPOptions = v: assert elem v [ 4 6 ]; {
+        addrPool = mkOption {
+          type = types.listOf types.str;
+          default = if v == 4
+            then [ "0.0.0.0/${toString (if type == "zone" then 24 else 28)}" ]
+            else [ "::/64" ];
+
+          description = ''
+            Address pool to assign to a network. If
+            <literal>::/64</literal> or <literal>0.0.0.0/24</literal> is specified,
+            <citerefentry><refentrytitle>systemd.network</refentrytitle><manvolnum>5</manvolnum>
+            </citerefentry> will assign an ULA IPv6 or private IPv4 address from
+            the address-pool of the given size to the interface.
+
+            Please note that NATv6 is currently not supported since <literal>IPMasquerade</literal>
+            doesn't support IPv6. If this is still needed, it's recommended to do it like this:
+
+            <screen>
+            <prompt># </prompt>ip6tables -t nat -A POSTROUTING -o eth0 -j MASQUERADE
+            </screen>
+          '';
+        };
+      } // (optionalAttrs (v == 4) {
+        nat = mkOption {
+          default = true;
+          type = types.bool;
+          description = ''
+            Whether to set-up a basic NAT to enable internet access for the nspawn containers.
+          '';
+        };
+      });
+    in
+      assert elem type [ "veth" "zone" ]; {
+        v4 = mkIPOptions 4;
+        v6 = mkIPOptions 6;
+      };
+
+  mkImage = name: config:
+    { container = import "${config.nixpkgs}/nixos/lib/eval-config.nix" {
+        system = pkgs.system;
+        modules = [
+          ({ pkgs, ... }: {
+            boot.isContainer = true;
+            networking = {
+              hostName = name;
+              useHostResolvConf = false;
+              useDHCP = false;
+              useNetworkd = true;
+            };
+            systemd.network.networks."20-host0" = {
+              matchConfig = {
+                Virtualization = "container";
+                Name = "host0";
+              };
+              dhcpConfig.UseTimezone = "yes";
+              networkConfig = {
+                DHCP = "yes";
+                LLDP = "yes";
+                EmitLLDP = "customer-bridge";
+                LinkLocalAddressing = "yes";
+              };
+              address = mkIf (cfg.${name}.network != null) (
+                cfg.${name}.network.v4.static.containerPool
+                ++ cfg.${name}.network.v6.static.containerPool
+              );
+            };
+          })
+        ] ++ (config.config);
+        prefix = [ "nixos" "containers" "instances" name "config" ];
+      };
+      inherit config;
+    };
+
+  mkContainer = cfg: let inherit (cfg) container config; in mkMerge [
+    {
+      execConfig = mkMerge [
+        {
+          Boot = false;
+          Parameters = "${container.config.system.build.toplevel}/init";
+          Ephemeral = yesNo config.ephemeral;
+        }
+        (mkIf (!config.ephemeral) {
+          LinkJournal = mkDefault "guest";
+        })
+      ];
+      filesConfig = mkIf config.sharedNix {
+        BindReadOnly = [ "/nix/store" "/nix/var/nix/db" "/nix/var/nix/daemon-socket" ];
+      };
+      networkConfig = mkMerge [
+        (mkIf (config.zone != null || config.network != null) {
+          Private = true;
+          VirtualEthernet = "yes";
+        })
+        (mkIf (config.zone != null) {
+          Zone = config.zone;
+        })
+      ];
+    }
+    (mkIf (!config.sharedNix) {
+      extraDrvConfig = let
+        info = pkgs.closureInfo {
+          rootPaths = [ container.config.system.build.toplevel ];
+        };
+      in pkgs.runCommand "bindmounts.nspawn" { }
+        ''
+          touch $out
+          echo "[Files]" > $out
+
+          cat ${info}/store-paths | while read line
+          do
+            echo "BindReadOnly=$line" >> $out
+          done
+        '';
+    })
+  ];
+
+  images = mapAttrs mkImage cfg;
+in {
+  options.nixos.containers = {
+    zones = mkOption {
+      type = types.attrsOf (types.submodule {
+        options = mkNetworkingOpts "zone";
+      });
+      default = {};
+      description = ''
+        Networking zones for nspawn containers. In this mode, the host-side
+        of the virtual ethernet of a machine is managed by an interface named
+        <literal>vz-&lt;name&gt;</literal>.
+      '';
+    };
+
+    instances = mkOption {
+      default = {};
+      type = types.attrsOf (types.submodule {
+        options = {
+          sharedNix = mkOption {
+            default = true;
+            type = types.bool;
+            description = ''
+              <warning>
+                <para>Experimental setting! Expect things to break!</para>
+              </warning>
+
+              With this option <emphasis>disabled</emphasis>, only the needed store-paths will
+              be mounted into the container rather than the entire store.
+            '';
+          };
+
+          ephemeral = mkEnableOption "ephemeral container" // {
+            description = ''
+              <literal>ephemeral</literal> means that the container's rootfs will be wiped
+              before every startup. See <citerefentry><refentrytitle>systemd.nspawn</refentrytitle>
+              <manvolnum>5</manvolnum></citerefentry> for further context.
+            '';
+          };
+
+          nixpkgs = mkOption {
+            default = pkgs.path;
+            type = types.path;
+            description = ''
+              Path to the `nixpkgs`-checkout or channel to use for the container.
+            '';
+          };
+
+          zone = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = ''
+              Name of the networking zone defined by <citerefentry>
+              <refentrytitle>systemd.nspawn</refentrytitle><manvolnum>5</manvolnum></citerefentry>.
+            '';
+          };
+
+          network = mkOption {
+            type = types.nullOr (types.submodule {
+              options = recUpdate3
+                (mkNetworkingOpts "veth")
+                (mkStaticNetOpts 4)
+                (mkStaticNetOpts 6);
+            });
+            default = null;
+            description = ''
+              Networking options for a single container. With this option used, a
+              <literal>veth</literal>-pair is created. It's possible to configure a dynamically
+              managed network with private IPv4 and ULA IPv6 the same way like zones.
+              Additionally, it's possible to statically assign addresses to a container here.
+            '';
+          };
+
+          config = mkOption {
+            description = ''
+              NixOS configuration for the container. See <citerefentry>
+              <refentrytitle>configuration.nix</refentrytitle><manvolnum>5</manvolnum>
+              </citerefentry> for available options.
+            '';
+            default = {};
+            type = mkOptionType {
+              name = "NixOS configuration";
+              merge = const (map (x: rec { imports = [ x.value ]; key = _file; _file = x.file; }));
+            };
+          };
+        };
+      });
+
+      description = ''
+        Attribute set to define <citerefentry><refentrytitle>systemd.nspawn</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry>-managed containers. With this attribute-set,
+        a network, a shared store and a NixOS configuration can be declared for each running
+        container.
+
+        The container's state is managed in <filename>/var/lib/machines/&lt;name&gt;</filename>.
+        A machine can be started with the
+        <filename>systemd-nspawn@&lt;name&gt;.service</filename>-unit, during runtime it can
+        be accessed with <citerefentry><refentrytitle>machinectl</refentrytitle>
+        <manvolnum>1</manvolnum></citerefentry>.
+
+        Please note that if both <xref linkend="opt-nixos.containers.instances._name_.network" />
+        &amp; <xref linkend="opt-nixos.containers.instances._name_.zone" /> are
+        <literal>null</literal>, the container will use the host's network.
+      '';
+    };
+  };
+
+  config = mkIf (cfg != {}) {
+    assertions = [
+      { assertion = !config.boot.isContainer;
+        description = ''
+          Cannot start containers inside a container!
+        '';
+      }
+    ] ++ (flip concatMap (attrNames config.nixos.containers.instances) (n: let inst = cfg.${n}; in [
+      { assertion = inst.zone != null -> (config.nixos.containers.zones != null && config.nixos.containers.zones ? ${inst.zone});
+        message = ''
+          No configuration found for zone `${inst.zone}'!
+          (Invalid container: ${n})
+        '';
+      }
+      { assertion = inst.zone != null -> dynamicAddrsDisabled inst;
+        message = ''
+          Cannot assign additional generic address-pool to a veth-pair if corresponding
+          container `${n}' already uses zone `${inst.zone}'!
+        '';
+      }
+    ]));
+
+    services.radvd = {
+      enable = true;
+      config = ''
+        ${concatMapStrings
+          (x: mkRadvdSection "veth" x cfg.${x}.network.v6.addrPool)
+          (filter
+            (n: cfg.${n}.network != null && cfg.${n}.zone == null)
+            (attrNames cfg))
+        }
+        ${concatMapStrings
+          (x: mkRadvdSection "zone" x config.nixos.containers.zones.${x}.v6.addrPool)
+          (attrNames config.nixos.containers.zones)
+        }
+      '';
+    };
+
+    systemd = {
+      network.networks = mkMerge
+        ((flip mapAttrsToList cfg (name: config: optionalAttrs (config.network != null && config.zone == null) {
+          "20-${ifacePrefix "veth"}-${name}" = {
+            matchConfig = mkMatchCfg "veth" name;
+            address = config.network.v4.addrPool
+              ++ config.network.v6.addrPool
+              ++ optionals (config.network.v4.static.hostAddresses != null)
+                config.network.v4.static.hostAddresses
+              ++ optionals (config.network.v6.static.hostAddresses != null)
+                config.network.v6.static.hostAddresses;
+            networkConfig = mkNetworkCfg (config.network.v4.addrPool != []) config.network.v4.nat;
+          };
+        }))
+        ++ (flip mapAttrsToList config.nixos.containers.zones (name: zone: {
+          "20-${ifacePrefix "zone"}-${name}" = {
+            matchConfig = mkMatchCfg "zone" name;
+            address = zone.v4.addrPool
+              ++ zone.v6.addrPool
+              ++ (flatten (flip mapAttrsToList cfg
+                (name: config: optionals (config.zone != null && config.network != null)
+                  (config.network.v4.static.hostAddresses ++ config.network.v6.static.hostAddresses)
+                )));
+            networkConfig = mkNetworkCfg true zone.v4.nat;
+          };
+        })));
+
+      nspawn = mapAttrs (const mkContainer) images;
+      targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
+      services = listToAttrs (flip map (attrNames cfg) (container:
+        nameValuePair "systemd-nspawn@${container}" {
+          preStart = mkBefore ''
+            mkdir -p /var/lib/machines/${container}/{etc,var}
+            touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
+          '';
+        }
+      ));
+    };
+  };
+}
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
new file mode 100644
index 000000000000..32d6b50832b9
--- /dev/null
+++ b/nixos/tests/containers-next.nix
@@ -0,0 +1,43 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "container-tests";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes.server = { pkgs, lib, ... }: {
+    nixos.containers.instances = {
+      container0 = {
+        nixpkgs = builtins.fetchTarball "https://github.com/Ma27/nixpkgs/archive/88661bfb6443d0269fbab35b773ca9b9d469d8ba.tar.gz";
+        network = {
+        };
+      };
+      container1 = {
+        sharedNix = false;
+        nixpkgs = ../..;
+        zone = "foo";
+        config = { pkgs, ... }: {
+          environment.systemPackages = [ pkgs.hello ];
+        };
+      };
+    };
+    nixos.containers.zones = {
+      foo = {};
+    };
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+      interfaces.eth1.useDHCP = true;
+    };
+    programs.mtr.enable = true;
+    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
+    time.timeZone = "Europe/Berlin";
+    networking.firewall.allowedUDPPorts = [ 67 68 546 547 ];
+  };
+
+  testScript = ''
+    start_all()
+
+    server.shutdown()
+  '';
+})
