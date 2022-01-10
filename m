From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos/networkd: add Netdev ipvtapConfig Option for systemd v249
Date: Mon, 10 Jan 2022 00:05:11 +0000
Message-ID: <154207.patch.a71a84631636@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/a71a84631636c9b4d8984a81a4946a6fc4b797eb
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 508e5d01ac77..3981f3661487 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -228,6 +228,8 @@ let
 
       sectionIPVLAN = checkUnitConfig "IPVLAN" ipvlanChecks;
 
+      sectionIPVTAP = checkUnitConfig "IPVTAP" ipvlanChecks;
+
       sectionVXLAN = checkUnitConfig "VXLAN" [
         (assertOnlyFields [
           "VNI"
@@ -1047,6 +1049,18 @@ let
       '';
     };
 
+    ipvtapConfig = mkOption {
+      default = {};
+      example = { Mode = "L2"; };
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionIPVTAP;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[IPVTAP]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
     vxlanConfig = mkOption {
       default = {};
       type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionVXLAN;
@@ -1661,6 +1675,10 @@ let
           [IPVLAN]
           ${attrsToSection def.ipvlanConfig}
         ''
+        + optionalString (def.ipvtapConfig != { }) ''
+          [IPVTAP]
+          ${attrsToSection def.ipvtapConfig}
+        ''
         + optionalString (def.vxlanConfig != { }) ''
           [VXLAN]
           ${attrsToSection def.vxlanConfig}
