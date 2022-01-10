From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] nixos/networkd: add Netdev bareudpConfig Option for systemd v249
Date: Mon, 10 Jan 2022 00:05:13 +0000
Message-ID: <154207.patch.e171be55645d@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/e171be55645dc2942e4184870a8a553d6c1a1087
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index b80db50e6da8..cd941f970f07 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -173,6 +173,7 @@ let
           "fou"
           "xfrm"
           "ifb"
+          "bareudp"
           "batadv"
         ])
         (assertByteFormat "MTUBytes")
@@ -306,6 +307,17 @@ let
         (assertValueOneOf "Independent" boolValues)
       ];
 
+      sectionBareUDP = checkUnitConfig "BareUDP" [
+        (assertOnlyFields [
+          "DestinationPort"
+          "EtherType"
+        ])
+        (assertHasField "DestinationPort")
+        (assertPort "DestinationPort")
+        (assertHasField "EtherType")
+        (assertValueOneOf "EtherType" ["ipv4" "ipv6" "mpls-uc" "mpls-mc"])
+      ];
+
       sectionTunnel = checkUnitConfig "Tunnel" [
         (assertOnlyFields [
           "Local"
@@ -1112,6 +1124,17 @@ let
       '';
     };
 
+    bareudpConfig = mkOption {
+      default = {};
+      type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionBareUDP;
+      description = ''
+        Each attribute in this set specifies an option in the
+        <literal>[BareUDP]</literal> section of the unit.  See
+        <citerefentry><refentrytitle>systemd.netdev</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for details.
+      '';
+    };
+
     tunnelConfig = mkOption {
       default = {};
       example = { Remote = "192.168.1.1"; };
@@ -1727,6 +1750,10 @@ let
           [GENEVE]
           ${attrsToSection def.geneveConfig}
         ''
+        + optionalString (def.bareudpConfig != { }) ''
+          [BareUDP]
+          ${attrsToSection def.bareudpConfig}
+        ''
         + optionalString (def.tunnelConfig != { }) ''
           [Tunnel]
           ${attrsToSection def.tunnelConfig}
