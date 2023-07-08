From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/networkd: add networkd-global useDHCP option
Date: Sat, 08 Jul 2023 00:50:36 +0000
Message-ID: <242158.patch.2a51da1edcbf@nixpkgs.nixlore.dev>
In-Reply-To: <242158@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158/commits/2a51da1edcbf735678eba12aa709c303600f36ec
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix        | 17 ++++
 .../tasks/network-interfaces-systemd.nix      | 80 ++++++++++---------
 2 files changed, 59 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 4879e549eac0..9593cfa3753f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2634,6 +2634,23 @@ let
       '';
     };
 
+    useDHCP = mkOption {
+      default = config.networking.useDHCP;
+      defaultText = literalExpression "config.networking.useDHCP";
+      example = true;
+      visible = initrd;
+      type = types.bool;
+      description = lib.mdDoc ''
+        Whether to configure networkd to use DHCP to obtain an IP address and
+        other configuration for network interfaces that are not manually
+        configured.
+
+        This option is a duplicate of the primary systemd networking config, but
+        is necessary when using the networkd in initrd while managing the
+        primary (stage-2) using a different solution (e.g. NetworkManager)
+      '';
+    };
+
     links = mkOption {
       default = {};
       inherit visible;
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 1b799cd407c4..3b319d0a54fa 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -44,47 +44,51 @@ let
       domains = override domains;
     };
 
-  genericDhcpNetworks = { initrd }: mkIf cfg.useDHCP {
-    networks."99-ethernet-default-dhcp" = {
-      # We want to match physical ethernet interfaces as commonly
-      # found on laptops, desktops and servers, to provide an
-      # "out-of-the-box" setup that works for common cases.  This
-      # heuristic isn't perfect (it could match interfaces with
-      # custom names that _happen_ to start with en or eth), but
-      # should be good enough to make the common case easy and can
-      # be overridden on a case-by-case basis using
-      # higher-priority networks or by disabling useDHCP.
+  genericDhcpNetworks = { initrd }:
+    let
+      networkCfg =
+        if initrd
+        then config.boot.initrd.systemd.network
+        else config.systemd.network;
+    in
+    mkIf networkCfg.useDHCP {
+      networks."99-ethernet-default-dhcp" = {
+        # We want to match physical ethernet interfaces as commonly
+        # found on laptops, desktops and servers, to provide an
+        # "out-of-the-box" setup that works for common cases.  This
+        # heuristic isn't perfect (it could match interfaces with
+        # custom names that _happen_ to start with en or eth), but
+        # should be good enough to make the common case easy and can
+        # be overridden on a case-by-case basis using
+        # higher-priority networks or by disabling useDHCP.
 
-      # Type=ether matches veth interfaces as well, and this is
-      # more likely to result in interfaces being configured to
-      # use DHCP when they shouldn't.
+        # Type=ether matches veth interfaces as well, and this is
+        # more likely to result in interfaces being configured to
+        # use DHCP when they shouldn't.
 
-      # When wait-online.anyInterface is enabled, RequiredForOnline really
-      # means "sufficient for online", so we can enable it.
-      # Otherwise, don't block the network coming online because of default networks.
-      matchConfig.Name = ["en*" "eth*"];
-      DHCP = "yes";
-      linkConfig.RequiredForOnline =
-        lib.mkDefault (if initrd
-        then config.boot.initrd.systemd.network.wait-online.anyInterface
-        else config.systemd.network.wait-online.anyInterface);
-      networkConfig.IPv6PrivacyExtensions = "kernel";
-    };
-    networks."99-wireless-client-dhcp" = {
-      # Like above, but this is much more likely to be correct.
-      matchConfig.WLANInterfaceType = "station";
-      DHCP = "yes";
-      linkConfig.RequiredForOnline =
-        lib.mkDefault config.systemd.network.wait-online.anyInterface;
-      networkConfig.IPv6PrivacyExtensions = "kernel";
-      # We also set the route metric to one more than the default
-      # of 1024, so that Ethernet is preferred if both are
-      # available.
-      dhcpV4Config.RouteMetric = 1025;
-      ipv6AcceptRAConfig.RouteMetric = 1025;
+        # When wait-online.anyInterface is enabled, RequiredForOnline really
+        # means "sufficient for online", so we can enable it.
+        # Otherwise, don't block the network coming online because of default networks.
+        matchConfig.Name = [ "en*" "eth*" ];
+        DHCP = "yes";
+        linkConfig.RequiredForOnline =
+          lib.mkDefault networkCfg.wait-online.anyInterface;
+        networkConfig.IPv6PrivacyExtensions = "kernel";
+      };
+      networks."99-wireless-client-dhcp" = {
+        # Like above, but this is much more likely to be correct.
+        matchConfig.WLANInterfaceType = "station";
+        DHCP = "yes";
+        linkConfig.RequiredForOnline =
+          lib.mkDefault networkCfg.wait-online.anyInterface;
+        networkConfig.IPv6PrivacyExtensions = "kernel";
+        # We also set the route metric to one more than the default
+        # of 1024, so that Ethernet is preferred if both are
+        # available.
+        dhcpV4Config.RouteMetric = 1025;
+        ipv6AcceptRAConfig.RouteMetric = 1025;
+      };
     };
-  };
-
 
   interfaceNetworks = mkMerge (forEach interfaces (i: {
     netdevs = mkIf i.virtual ({
