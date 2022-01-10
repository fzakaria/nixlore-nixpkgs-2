From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] nixos/networkd: add Netdev vxcanConfig Option for systemd v249
Date: Mon, 10 Jan 2022 00:05:17 +0000
Message-ID: <154207.patch.0f16b855f9d4@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/0f16b855f9d495d3337807db689825a569162d8f
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 870791dfa0c8..a4021d759c90 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -480,6 +480,13 @@ let
         (assertMacAddress "MACAddress")
       ];
 
+      sectionVXCAN = checkUnitConfig "VXCAN" [
+        (assertOnlyFields [
+          "Peer"
+        ])
+        (assertHasField "Peer")
+      ];
+
       sectionTun = checkUnitConfig "Tun" tunChecks;
 
       sectionTap = checkUnitConfig "Tap" tunChecks;
@@ -1371,6 +1378,17 @@ let
       '';
     };
 
+    vxcanConfig = mkOption {
+      default = {};
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionVXCAN;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[VXCAN]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
     tunConfig = mkOption {
       default = {};
       example = { User = "openvpn"; };
@@ -1990,6 +2008,10 @@ let
           [Peer]
           ${attrsToSection def.peerConfig}
         ''
+        + optionalString (def.vxcanConfig != { }) ''
+          [VXCAN]
+          ${attrsToSection def.vxcanConfig}
+        ''
         + optionalString (def.tunConfig != { }) ''
           [Tun]
           ${attrsToSection def.tunConfig}
