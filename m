From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/networkd: add Netdev ipvlanConfig Option for systemd v249
Date: Mon, 10 Jan 2022 00:05:09 +0000
Message-ID: <154207.patch.b6f26223ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/b6f26223ac7aad567feb0f6d79b3e9c15fe99a6e
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index fa5f8c6cd8d2..7c95ca4edf2f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -105,6 +105,15 @@ let
         (assertValueOneOf "Mode" ["private" "vepa" "bridge" "passthru"])
       ];
 
+      ipvlanChecks = [
+        (assertOnlyFields [
+          "Mode"
+          "Flags"
+        ])
+        (assertValueOneOf "Mode" ["L2" "L3" "L3S"])
+        (assertValueOneOf "Flags" ["bridge" "private" "vepa"])
+      ];
+
       tunChecks = [
         (assertOnlyFields [
           "MultiQueue"
@@ -117,6 +126,7 @@ let
         (assertValueOneOf "PacketInfo" boolValues)
         (assertValueOneOf "VNetHeader" boolValues)
       ];
+
     in {
 
       sectionNetdev = checkUnitConfig "Netdev" [
@@ -189,6 +199,7 @@ let
 
       sectionMACVTAP = checkUnitConfig "MACVTAP" macvlanChecks;
 
+      sectionIPVLAN = checkUnitConfig "IPVLAN" ipvlanChecks;
 
       sectionVXLAN = checkUnitConfig "VXLAN" [
         (assertOnlyFields [
@@ -985,6 +996,18 @@ let
       '';
     };
 
+    ipvlanConfig = mkOption {
+      default = {};
+      example = { Mode = "L2"; };
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionIPVLAN;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[IPVLAN]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
     vxlanConfig = mkOption {
       default = {};
       type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionVXLAN;
@@ -1591,6 +1614,10 @@ let
           [MACVTAP]
           ${attrsToSection def.macvtapConfig}
         ''
+        + optionalString (def.ipvlanConfig != { }) ''
+          [IPVLAN]
+          ${attrsToSection def.ipvlanConfig}
+        ''
         + optionalString (def.vxlanConfig != { }) ''
           [VXLAN]
           ${attrsToSection def.vxlanConfig}
