From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system/boot/initrd-network: Add explicit enable option for UDHCPC
Date: Tue, 23 Nov 2021 05:13:01 +0000
Message-ID: <147088.patch.d4f17491a3ef@nixpkgs.nixlore.dev>
In-Reply-To: <147088@nixpkgs.nixlore.dev>
References: <147088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147088/commits/d4f17491a3efbbbe23a9e872c03fdd99c0ba1bfa
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value implements the current behaviour of enabling UDHCPC in
initrd if the user has either the global or any per-interface `useDHCP`
option enabled, but making it an explicit option means that the user can
enable UDHCPC in initrd under other circumstances.
---
 nixos/modules/system/boot/initrd-network.nix | 29 ++++++++++++++------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index a1017c3e2420..37b0b50b04d9 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -7,10 +7,9 @@ let
   cfg = config.boot.initrd.network;
 
   dhcpInterfaces = lib.attrNames (lib.filterAttrs (iface: v: v.useDHCP == true) (config.networking.interfaces or {}));
-  doDhcp = config.networking.useDHCP || dhcpInterfaces != [];
-  dhcpIfShellExpr = if config.networking.useDHCP
-                      then "$(ls /sys/class/net/ | grep -v ^lo$)"
-                      else lib.concatMapStringsSep " " lib.escapeShellArg dhcpInterfaces;
+  dhcpIfShellExpr = if (config.networking.useDHCP || config.networking.networkmanager.enable)
+    then "$(ls /sys/class/net/ | grep -v ^lo$)"
+    else lib.concatMapStringsSep " " lib.escapeShellArg dhcpInterfaces;
 
   udhcpcScript = pkgs.writeScript "udhcp-script"
     ''
@@ -55,7 +54,7 @@ in
         configured using the `ip` kernel parameter,
         as described in [the kernel documentation](https://www.kernel.org/doc/Documentation/filesystems/nfs/nfsroot.txt).
         Otherwise, if
-        {option}`networking.useDHCP` is enabled, an IP address
+        {option}`boot.initrd.network.udhcpc.enable` is enabled, an IP address
         is acquired using DHCP.
 
         You should add the module(s) required for your network card to
@@ -75,13 +74,27 @@ in
       '';
     };
 
+    boot.initrd.network.udhcpc.enable = mkOption {
+      type = types.bool;
+      default = config.networking.useDHCP || dhcpInterfaces != [];
+      defaultText = "config.networking.useDHCP || dhcpInterfaces != []";
+      description = lib.mdDoc ''
+        Whether or not to enable using udhcpc to configure one or more network
+        interface(s) using DHCP.
+
+        Defaults to true if {option}`networking.useDHCP` or any
+        {option}`networking.interfaces.<name>.useDHCP` options are
+        enabled.
+      '';
+    };
+
     boot.initrd.network.udhcpc.extraArgs = mkOption {
       default = [];
       type = types.listOf types.str;
       description = lib.mdDoc ''
         Additional command-line arguments passed verbatim to udhcpc if
-        {option}`boot.initrd.network.enable` and {option}`networking.useDHCP`
-        are enabled.
+        {option}`boot.initrd.network.enable` and
+        {option}`boot.initrd.network.udhcpc.enable` are enabled.
       '';
     };
 
@@ -119,7 +132,7 @@ in
       ''
 
       # Otherwise, use DHCP.
-      + optionalString doDhcp ''
+      + optionalString cfg.udhcpc.enable ''
         # Bring up all interfaces.
         for iface in ${dhcpIfShellExpr}; do
           echo "bringing up network interface $iface..."
