From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/netns: init module to manage network namespaces
Date: Sun, 17 Jan 2021 15:58:10 +0000
Message-ID: <109643.patch.69e4bed0049e@nixpkgs.nixlore.dev>
In-Reply-To: <109643@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643/commits/69e4bed0049ea1f1769d5ff23b4f5d37ba3fc259
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/netns.nix | 134 ++++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 nixos/modules/services/networking/netns.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 62af18754cb5..ef3aa0b0c0ac 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1287,6 +1287,7 @@
   ./services/networking/netbird.nix
   ./services/networking/netbird/server.nix
   ./services/networking/netclient.nix
+  ./services/networking/netns.nix
   ./services/networking/networkd-dispatcher.nix
   ./services/networking/networkmanager.nix
   ./services/networking/newt.nix
diff --git a/nixos/modules/services/networking/netns.nix b/nixos/modules/services/networking/netns.nix
new file mode 100644
index 000000000000..2fde0a96c617
--- /dev/null
+++ b/nixos/modules/services/networking/netns.nix
@@ -0,0 +1,134 @@
+{
+  pkgs,
+  lib,
+  config,
+  options,
+  ...
+}:
+with lib;
+let
+  cfg = config.services.netns;
+  inherit (config) networking;
+  # Escape as required by: https://www.freedesktop.org/software/systemd/man/systemd.unit.html
+  escapeUnitName =
+    name:
+    lib.concatMapStrings (s: if lib.isList s then "-" else s) (
+      builtins.split "[^a-zA-Z0-9_.\\-]+" name
+    );
+in
+{
+  options.services.netns = {
+    namespaces = mkOption {
+      description = ''
+        Network namespaces to create.
+
+        Other services can join a network namespace named `netns` with:
+        ```
+        PrivateNetwork=true;
+        JoinsNamespaceOf="netns-''${netns}.service";
+        ```
+
+        So can `iproute2` with: `ip -n ''${netns}`
+
+        ::: {.warning}
+        You should usually create (or update via your VPN configuration's up script)
+        a file named `/etc/netns/''${netns}/resolv.conf`
+        that will be bind-mounted by `ip -n ''${netns}` onto `/etc/resolv.conf`,
+        which you'll also want to configure in the services joining this network namespace:
+        ```
+        BindReadOnlyPaths = ["/etc/netns/''${netns}/resolv.conf:/etc/resolv.conf"];
+        ```
+        :::
+      '';
+      default = { };
+      type = types.attrsOf (
+        types.submodule {
+          options.nftables = mkOption {
+            description = "Nftables ruleset within the network namespace.";
+            type = types.lines;
+            default = networking.nftables.ruleset;
+            defaultText = "config.networking.nftables.ruleset";
+          };
+          options.sysctl = options.boot.kernel.sysctl // {
+            description = "sysctl within the network namespace.";
+            default = config.boot.kernel.sysctl;
+            defaultText = literalMD "config.boot.kernel.sysctl";
+          };
+          options.service = mkOption {
+            description = "Systemd configuration specific to this netns service";
+            type = types.attrs;
+            default = { };
+          };
+        }
+      );
+    };
+  };
+  config = {
+    systemd.services = mapAttrs' (
+      name: c:
+      nameValuePair "netns-${escapeUnitName name}" (mkMerge [
+        {
+          description = "${name} network namespace";
+          before = [ "network.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            # Explanation: let systemd create the netns so that PrivateNetwork=true
+            # with JoinsNamespaceOf="netns-${name}.service" works.
+            PrivateNetwork = true;
+            # Explanation: PrivateNetwork=true implies PrivateMounts=true by default,
+            # which would prevent the persisting and sharing of /var/run/netns/$name
+            # causing `ip netns exec $name $SHELL` outside of this service to fail with:
+            # Error: Peer netns reference is invalid.
+            # As `stat -f -c %T /var/run/netns/$name` would not be "nsfs" in those mntns.
+            # See https://serverfault.com/questions/961504/cannot-create-nested-network-namespace
+            PrivateMounts = false;
+            ExecStart = [
+              # Explanation: register the netns with a binding mount
+              # to /var/run/netns/$name to keep it alive,
+              # and make sure resolv.conf can be used in BindReadOnlyPaths=
+              # For propagating changes in that file to the services bind mounting it,
+              # updating must not remove the file, but only truncate it.
+              (pkgs.writeShellScript "ip-netns-attach" ''
+                ${pkgs.iproute2}/bin/ip netns attach ${escapeShellArg name} $$
+                mkdir -p /etc/netns/${escapeShellArg name}
+                touch /etc/netns/${escapeShellArg name}/resolv.conf
+              '')
+
+              # Explanation: activating the loopback interface is almost always a good thing.
+              "${pkgs.iproute2}/bin/ip link set dev lo up"
+
+              # Explanation: use --ignore because some keys
+              # may no longer exist in that new namespace,
+              # like net.ipv6.conf.eth0.addr_gen_mode or net.core.rmem_max
+              ''
+                ${pkgs.procps}/bin/sysctl --ignore -p ${
+                  pkgs.writeScript "sysctl" (
+                    concatStrings (
+                      mapAttrsToList (
+                        n: v: optionalString (v != null) "${n}=${if v == false then "0" else toString v}\n"
+                      ) c.sysctl
+                    )
+                  )
+                }
+              ''
+            ]
+            ++
+              # Description: load the nftables ruleset of this netns.
+              optional networking.nftables.enable (
+                pkgs.writeScript "nftables-ruleset" ''
+                  #!${pkgs.nftables}/bin/nft -f
+                  flush ruleset
+                  ${c.nftables}
+                ''
+              );
+            # Description: unregister the netns from the tracking mecanism of iproute2.
+            ExecStop = "${pkgs.iproute2}/bin/ip netns delete ${escapeShellArg name}";
+          };
+        }
+        c.service
+      ])
+    ) cfg.namespaces;
+    meta.maintainers = with lib.maintainers; [ julm ];
+  };
+}
