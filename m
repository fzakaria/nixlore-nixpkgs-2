From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] nixos/networkd: add Netdev macvtapConfig Option for systemd v249
Date: Mon, 10 Jan 2022 00:05:08 +0000
Message-ID: <154207.patch.05c3ec5b8659@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/05c3ec5b8659998bf681873f34c35d686f08fa81
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 3cfb91fab7d6..fa5f8c6cd8d2 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -187,6 +187,8 @@ let
 
       sectionMACVLAN = checkUnitConfig "MACVLAN" macvlanChecks;
 
+      sectionMACVTAP = checkUnitConfig "MACVTAP" macvlanChecks;
+
 
       sectionVXLAN = checkUnitConfig "VXLAN" [
         (assertOnlyFields [
@@ -971,6 +973,18 @@ let
       '';
     };
 
+    macvtapConfig = mkOption {
+      default = {};
+      example = { Mode = "private"; };
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionMACVTAP;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[MACVTAP]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
     vxlanConfig = mkOption {
       default = {};
       type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionVXLAN;
@@ -1573,6 +1587,10 @@ let
           [MACVLAN]
           ${attrsToSection def.macvlanConfig}
         ''
+        + optionalString (def.macvtapConfig != { }) ''
+          [MACVTAP]
+          ${attrsToSection def.macvtapConfig}
+        ''
         + optionalString (def.vxlanConfig != { }) ''
           [VXLAN]
           ${attrsToSection def.vxlanConfig}
