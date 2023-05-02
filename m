From: "Eduard Bachmakov" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initrd: Include hostname in udhcpc DHCP options
Date: Tue, 02 May 2023 15:10:24 +0000
Message-ID: <229488.patch.a390e6143713@nixpkgs.nixlore.dev>
In-Reply-To: <229488@nixpkgs.nixlore.dev>
References: <229488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229488/commits/a390e6143713005c543483b322fd5529cbe6737c
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use case: host discovery for remote unlock. E.g.

* fixed address assigned based on the DHCP client's hostname
  (as opposed to e.g. MAC address)
* automated DNS record creation/update based on the DHCP client's hostname
---
 nixos/doc/manual/release-notes/rl-2305.section.md |  2 ++
 nixos/modules/system/boot/initrd-network.nix      | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index fc836a94a3dc..8b43f4f76612 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -364,6 +364,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 - `services.dhcpcd` service now don't solicit or accept IPv6 Router Advertisements on interfaces that use static IPv6 addresses.
   If network uses both IPv6 Unique local addresses (ULA) and global IPv6 address auto-configuration with SLAAC, must add the parameter `networking.dhcpcd.IPv6rs = true;`.
 
+- initrd's `udhcpc` DHCP client now supplies the [networking.hostName](options.html#networking.hostName) as a DHCP option by default.
+
 - The module `services.headscale` was refactored to be compliant with [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). To be precise, this means that the following things have changed:
 
   - Most settings has been migrated under [services.headscale.settings](#opt-services.headscale.settings) which is an attribute-set that
diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index e8bbf1d04032..68bcafdaa196 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -39,6 +39,7 @@ let
       fi
     '';
 
+  udhcpcHostnameArg = lib.optionalString (cfg.udhcpc.hostName != "") "-x hostname:${cfg.udhcpc.hostName}";
   udhcpcArgs = toString cfg.udhcpc.extraArgs;
 
 in
@@ -79,6 +80,15 @@ in
       '';
     };
 
+    boot.initrd.network.udhcpc.hostName = mkOption {
+      default = config.networking.hostName;
+      defaultText = literalExpression "config.networking.hostName";
+      type = types.str;
+      description = lib.mdDoc ''
+        Hostname to include in the DHCPDISCOVER request (DHCP client option 12).
+      '';
+    };
+
     boot.initrd.network.udhcpc.extraArgs = mkOption {
       default = [];
       type = types.listOf types.str;
@@ -133,7 +143,7 @@ in
         # Acquire DHCP leases.
         for iface in ${dhcpIfShellExpr}; do
           echo "acquiring IP address via DHCP on $iface..."
-          udhcpc --quit --now -i $iface -O staticroutes --script ${udhcpcScript} ${udhcpcArgs}
+          udhcpc --quit --now -i $iface -O staticroutes ${udhcpcHostnameArg} --script ${udhcpcScript} ${udhcpcArgs}
         done
       ''
 
