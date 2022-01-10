From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] nixos/networkd: add Netdev MACsec Options for systemd v249
Date: Mon, 10 Jan 2022 00:05:16 +0000
Message-ID: <154207.patch.c843db9a847b@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/c843db9a847b5d1b88b58c7c2cb21db5dddf5c3e
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 114 +++++++++++++++++++++++++
 1 file changed, 114 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 3eda1c8d78b8..870791dfa0c8 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -364,6 +364,60 @@ let
         (assertValueOneOf "Layer2SpecificHeader" ["none" "default"])
       ];
 
+      sectionMACsec = checkUnitConfig "MACsec" [
+        (assertOnlyFields [
+          "Port"
+          "Encrypt"
+        ])
+        (assertPort "Port")
+        (assertValueOneOf "Encrypt" boolValues)
+      ];
+
+      sectionMACsecReceiveChannel = checkUnitConfig "MACsecReceiveChannel" [
+        (assertOnlyFields [
+          "Port"
+          "MACAddress"
+        ])
+        (assertHasField "Port")
+        (assertPort "Port")
+        (assertHasField "MACAddress")
+        (assertMacAddress "MACAddress")
+      ];
+
+      # NOTE The Key directive is missing on purpose here, please
+      # do not add it to this list. The nix store is world-readable let's
+      # refrain ourselves from providing a footgun.
+      sectionMACsecTransmitAssociation = checkUnitConfig "MACsecTransmitAssociation" [
+        (assertOnlyFields [
+          "PacketNumber"
+          "KeyId"
+          "KeyFile"
+          "Activate"
+          "UseForEncoding"
+        ])
+        (assertHasField "KeyId")
+        (assertRange "KeyId" 0 255)
+        (assertValueOneOf "Activate" boolValues)
+        (assertValueOneOf "UseForEncoding" boolValues)
+      ];
+
+      # NOTE The Key directive is missing on purpose here, please
+      # do not add it to this list. The nix store is world-readable let's
+      # refrain ourselves from providing a footgun.
+      sectionMACsecReceiveAssociation = checkUnitConfig "MACsecReceiveAssociation" [
+        (assertOnlyFields [
+          "Port"
+          "MACAddress"
+          "PacketNumber"
+          "KeyId"
+          "KeyFile"
+          "Activate"
+        ])
+        (assertHasField "KeyId")
+        (assertRange "KeyId" 0 255)
+        (assertValueOneOf "Activate" boolValues)
+      ];
+
       sectionTunnel = checkUnitConfig "Tunnel" [
         (assertOnlyFields [
           "Local"
@@ -1237,6 +1291,50 @@ let
       '';
     };
 
+    macsecConfig = mkOption {
+      default = {};
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionMACsec;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[MACsec]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
+    macsecReceiveChannelConfig = mkOption {
+      default = {};
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionMACsecReceiveChannel;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[MACsecReceiveChannel]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
+    macsecTransmitAssociationConfig = mkOption {
+      default = {};
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionMACsecTransmitAssociation;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[MACsecTransmitAssociation]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
+    macsecReceiveAssociationConfig = mkOption {
+      default = {};
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionMACsecReceiveAssociation;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[MACsecReceiveAssociation]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
     tunnelConfig = mkOption {
       default = {};
       example = { Remote = "192.168.1.1"; };
@@ -1864,6 +1962,22 @@ let
           [L2TPSession]
           ${attrsToSection x.l2tpSessionConfig}
         '')
+        + optionalString (def.macsecConfig != { }) ''
+          [MACsec]
+          ${attrsToSection def.macsecConfig}
+        ''
+        + optionalString (def.macsecReceiveChannelConfig != { }) ''
+          [MACsecReceiveChannel]
+          ${attrsToSection def.macsecReceiveChannelConfig}
+        ''
+        + optionalString (def.macsecTransmitAssociationConfig != { }) ''
+          [MACsecTransmitAssociation]
+          ${attrsToSection def.macsecTransmitAssociationConfig}
+        ''
+        + optionalString (def.macsecReceiveAssociationConfig != { }) ''
+          [MACsecReceiveAssociation]
+          ${attrsToSection def.macsecReceiveAssociationConfig}
+        ''
         + optionalString (def.tunnelConfig != { }) ''
           [Tunnel]
           ${attrsToSection def.tunnelConfig}
