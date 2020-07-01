From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/networkd: update options for systemd 245
Date: Wed, 01 Jul 2020 17:38:44 +0000
Message-ID: <91960.patch.e9d13d37515c@nixpkgs.nixlore.dev>
In-Reply-To: <91960@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960/commits/e9d13d37515cde47ec24410ca19866e68e5a7bd5
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #91761
---
 nixos/modules/system/boot/networkd.nix | 183 ++++++++++++++++++++-----
 1 file changed, 152 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 0fc2c6133b76..2ccd0a38dab4 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -16,7 +16,8 @@ let
       "MACAddress"
       "NamePolicy"
       "Name"
-      "OriginalName"
+      "AlternativeNamesPolicy"
+      "AlternativeName"
       "MTUBytes"
       "BitsPerSecond"
       "Duplex"
@@ -24,6 +25,8 @@ let
       "WakeOnLan"
       "Port"
       "Advertise"
+      "ReceiveChecksumOffload"
+      "TransmitChecksumOffload"
       "TCPSegmentationOffload"
       "TCP6SegmentationOffload"
       "GenericSegmentationOffload"
@@ -33,6 +36,8 @@ let
       "TxChannels"
       "OtherChannels"
       "CombinedChannels"
+      "RxBufferSize"
+      "TxBufferSize"
     ])
     (assertValueOneOf "MACAddressPolicy" ["persistent" "random" "none"])
     (assertMacAddress "MACAddress")
@@ -42,20 +47,32 @@ let
     (assertValueOneOf "AutoNegotiation" boolValues)
     (assertValueOneOf "WakeOnLan" ["phy" "unicast" "multicast" "broadcast" "arp" "magic" "secureon" "off"])
     (assertValueOneOf "Port" ["tp" "aui" "bnc" "mii" "fibre"])
+    (assertValueOneOf "ReceiveChecksumOffload" boolValues)
+    (assertValueOneOf "TransmitChecksumOffload" boolValues)
     (assertValueOneOf "TCPSegmentationOffload" boolValues)
     (assertValueOneOf "TCP6SegmentationOffload" boolValues)
     (assertValueOneOf "GenericSegmentationOffload" boolValues)
-    (assertValueOneOf "UDPSegmentationOffload" boolValues)
     (assertValueOneOf "GenericReceiveOffload" boolValues)
     (assertValueOneOf "LargeReceiveOffload" boolValues)
     (assertInt "RxChannels")
+    # The following checks won't work on nix <= 2.2
+    # see https://github.com/NixOS/nix/pull/2378
+    #
+    # Add this again when we'll have drop the
+    # nix < 2.2 support.
+    # (assertRange "RxChannels" 1 4294967295)
     (assertMinimum "RxChannels" 1)
     (assertInt "TxChannels")
+    # (assertRange "TxChannels" 1 4294967295)
     (assertMinimum "TxChannels" 1)
     (assertInt "OtherChannels")
+    # (assertRange "OtherChannels" 1 4294967295)
     (assertMinimum "OtherChannels" 1)
     (assertInt "CombinedChannels")
+    # (assertRange "CombinedChannels" 1 4294967295)
     (assertMinimum "CombinedChannels" 1)
+    (assertInt "RxBufferSize")
+    (assertInt "TxBufferSize")
   ];
 
   checkNetdev = checkUnitConfig "Netdev" [
@@ -74,6 +91,7 @@ let
       "dummy"
       "gre"
       "gretap"
+      "erspan"
       "ip6gre"
       "ip6tnl"
       "ip6gretap"
@@ -90,12 +108,17 @@ let
       "vti6"
       "vxlan"
       "geneve"
+      "l2tp"
+      "macsec"
       "vrf"
       "vcan"
       "vxcan"
       "wireguard"
       "netdevsim"
+      "nlmon"
+      "fou"
       "xfrm"
+      "ifb"
     ])
     (assertByteFormat "MTUBytes")
     (assertMacAddress "MACAddress")
@@ -105,6 +128,7 @@ let
     (assertOnlyFields [
       "Table"
     ])
+    (assertInt "Table")
     (assertMinimum "Table" 0)
   ];
 
@@ -115,14 +139,14 @@ let
     (assertOnlyFields [
       "PrivateKeyFile"
       "ListenPort"
-      "FwMark"
+      "FirewallMark"
     ])
     # The following check won't work on nix <= 2.2
     # see https://github.com/NixOS/nix/pull/2378
     #
     # Add this again when we'll have drop the
     # nix < 2.2 support.
-    # (assertRange "FwMark" 1 4294967295)
+    # (assertRange "FirewallMark" 1 4294967295)
   ];
 
   # NOTE The PresharedKey directive is missing on purpose here, please
@@ -136,7 +160,7 @@ let
       "Endpoint"
       "PersistentKeepalive"
     ])
-    (assertRange "PersistentKeepalive" 1 65535)
+    (assertRange "PersistentKeepalive" 0 65535)
   ];
 
   checkVlan = checkUnitConfig "VLAN" [
@@ -163,9 +187,10 @@ let
 
   checkVxlan = checkUnitConfig "VXLAN" [
     (assertOnlyFields [
-      "Id"
+      "VNI"
       "Remote"
       "Local"
+      "Group"
       "TOS"
       "TTL"
       "MacLearning"
@@ -181,12 +206,15 @@ let
       "RemoteChecksumTx"
       "RemoteChecksumRx"
       "GroupPolicyExtension"
+      "GenericProtocolExtension"
       "DestinationPort"
       "PortRange"
       "FlowLabel"
+      "IPDoNotFragment"
     ])
-    (assertRange "TTL" 0 255)
+    (assertRange "VNI" 1 16777215)
     (assertValueOneOf "MacLearning" boolValues)
+    (assertInt "MaximumFDBEntries")
     (assertValueOneOf "ReduceARPProxy" boolValues)
     (assertValueOneOf "L2MissNotification" boolValues)
     (assertValueOneOf "L3MissNotification" boolValues)
@@ -197,7 +225,9 @@ let
     (assertValueOneOf "RemoteChecksumTx" boolValues)
     (assertValueOneOf "RemoteChecksumRx" boolValues)
     (assertValueOneOf "GroupPolicyExtension" boolValues)
+    (assertValueOneOf "GenericProtocolExtension" boolValues)
     (assertRange "FlowLabel" 0 1048575)
+    (assertValueOneOf "IPDoNotFragment" (boolValues + ["inherit"]))
   ];
 
   checkTunnel = checkUnitConfig "Tunnel" [
@@ -215,14 +245,31 @@ let
       "OutputKey"
       "Mode"
       "Independent"
+      "AssignToLoopback"
       "AllowLocalRemote"
+      "FooOverUDP"
+      "FOUDestinationPort"
+      "FOUSourcePort"
+      "Encapsulation"
+      "IPv6RapidDeploymentPrefix"
+      "ISATAP"
+      "SerializeTunneledPackets"
+      "ERSPANIndex"
     ])
     (assertRange "TTL" 0 255)
     (assertValueOneOf "DiscoverPathMTU" boolValues)
     (assertValueOneOf "CopyDSCP" boolValues)
     (assertValueOneOf "Mode" ["ip6ip6" "ipip6" "any"])
     (assertValueOneOf "Independent" boolValues)
+    (assertValueOneOf "AssignToLoopback" boolValues)
     (assertValueOneOf "AllowLocalRemote" boolValues)
+    (assertValueOneOf "FooOverUDP" boolValues)
+    (assertPort "FOUDestinationPort")
+    (assertPort "FOUSourcePort")
+    (assertValueOneOf "Encapsulation" ["FooOverUDP" "GenericUDPEncapsulation"])
+    (assertValueOneOf "ISATAP" boolValues)
+    (assertValueOneOf "SerializeTunneledPackets" boolValues)
+    (assertRange "ERSPANIndex" 1 1048575)
   ];
 
   checkPeer = checkUnitConfig "Peer" [
@@ -235,14 +282,12 @@ let
 
   tunTapChecks = [
     (assertOnlyFields [
-      "OneQueue"
       "MultiQueue"
       "PacketInfo"
       "VNetHeader"
       "User"
       "Group"
     ])
-    (assertValueOneOf "OneQueue" boolValues)
     (assertValueOneOf "MultiQueue" boolValues)
     (assertValueOneOf "PacketInfo" boolValues)
     (assertValueOneOf "VNetHeader" boolValues)
@@ -262,6 +307,9 @@ let
       "DownDelaySec"
       "LearnPacketIntervalSec"
       "AdSelect"
+      "AdActorSystemPriority"
+      "AdUserPortKey"
+      "AdActorSystem"
       "FailOverMACPolicy"
       "ARPValidate"
       "ARPIntervalSec"
@@ -272,6 +320,7 @@ let
       "PacketsPerSlave"
       "GratuitousARP"
       "AllSlavesActive"
+      "DynamicTransmitLoadBalancing"
       "MinLinks"
     ])
     (assertValueOneOf "Mode" [
@@ -292,6 +341,8 @@ let
     ])
     (assertValueOneOf "LACPTransmitRate" ["slow" "fast"])
     (assertValueOneOf "AdSelect" ["stable" "bandwidth" "count"])
+    (assertRange "AdActorSystemPriority" 1 65535)
+    (assertRange "AdUserPortKey" 0 1023)
     (assertValueOneOf "FailOverMACPolicy" ["none" "active" "follow"])
     (assertValueOneOf "ARPValidate" ["none" "active" "backup" "all"])
     (assertValueOneOf "ARPAllTargets" ["any" "all"])
@@ -300,6 +351,9 @@ let
     (assertRange "PacketsPerSlave" 0 65535)
     (assertRange "GratuitousARP" 0 255)
     (assertValueOneOf "AllSlavesActive" boolValues)
+    (assertValueOneOf "DynamicTransmitLoadBalancing" boolValues)
+    (assertInt "MinLinks")
+    (assertMinimum "MinLinks" 0)
   ];
 
   checkXfrm = checkUnitConfig "Xfrm" [
@@ -323,6 +377,7 @@ let
       "DHCPServer"
       "LinkLocalAddressing"
       "IPv4LLRoute"
+      "DefaultRouteOnDevice"
       "IPv6Token"
       "LLMNR"
       "MulticastDNS"
@@ -336,6 +391,7 @@ let
       "Gateway"
       "DNS"
       "Domains"
+      "DNSDefaultRoute"
       "NTP"
       "IPForward"
       "IPMasquerade"
@@ -356,33 +412,43 @@ let
       "MACVLAN"
       "VXLAN"
       "Tunnel"
+      "MACsec"
       "ActiveSlave"
       "PrimarySlave"
       "ConfigureWithoutCarrier"
+      "IgnoreCarrierLoss"
       "Xfrm"
       "KeepConfiguration"
     ])
     # Note: For DHCP the values both, none, v4, v6 are deprecated
-    (assertValueOneOf "DHCP" ["yes" "no" "ipv4" "ipv6" "both" "none" "v4" "v6"])
+    (assertValueOneOf "DHCP" ["yes" "no" "ipv4" "ipv6"])
     (assertValueOneOf "DHCPServer" boolValues)
-    (assertValueOneOf "LinkLocalAddressing" ["yes" "no" "ipv4" "ipv6" "ipv4-fallback" "fallback"])
+    (assertValueOneOf "LinkLocalAddressing" ["yes" "no" "ipv4" "ipv6" "fallback" "ipv4-fallback"])
     (assertValueOneOf "IPv4LLRoute" boolValues)
-    (assertValueOneOf "LLMNR" ["yes" "resolve" "no"])
-    (assertValueOneOf "MulticastDNS" ["yes" "resolve" "no"])
-    (assertValueOneOf "DNSOverTLS" ["opportunistic" "no"])
-    (assertValueOneOf "DNSSEC" ["yes" "allow-downgrade" "no"])
-    (assertValueOneOf "LLDP" ["yes" "routers-only" "no"])
-    (assertValueOneOf "EmitLLDP" ["yes" "no" "nearest-bridge" "non-tpmr-bridge" "customer-bridge"])
-    (assertValueOneOf "IPForward" ["yes" "no" "ipv4" "ipv6"])
+    (assertValueOneOf "DefaultRouteOnDevice" boolValues)
+    (assertValueOneOf "LLMNR" (boolValues ++ ["resolve"]))
+    (assertValueOneOf "MulticastDNS" (boolValues ++ ["resolve"]))
+    (assertValueOneOf "DNSOverTLS" (boolValues ++ ["opportunistic"]))
+    (assertValueOneOf "DNSSEC" (boolValues ++ ["allow-downgrade"]))
+    (assertValueOneOf "LLDP" (boolValues ++ ["routers-only"]))
+    (assertValueOneOf "EmitLLDP" (boolValues ++ ["nearest-bridge" "non-tpmr-bridge" "customer-bridge"]))
+    (assertValueOneOf "DNSDefaultRoute" boolValues)
+    (assertValueOneOf "IPForward" (boolValues ++ ["ipv4" "ipv6"]))
     (assertValueOneOf "IPMasquerade" boolValues)
-    (assertValueOneOf "IPv6PrivacyExtensions" ["yes" "no" "prefer-public" "kernel"])
+    (assertValueOneOf "IPv6PrivacyExtensions" (boolValues ++ ["prefer-public" "kernel"]))
     (assertValueOneOf "IPv6AcceptRA" boolValues)
+    (assertInt "IPv6DuplicateAddressDetection")
+    (assertMinimum "IPv6DuplicateAddressDetection" 0)
+    (assertInt "IPv6HopLimit")
+    (assertMinimum "IPv6HopLimit" 0)
     (assertValueOneOf "IPv4ProxyARP" boolValues)
     (assertValueOneOf "IPv6ProxyNDP" boolValues)
-    (assertValueOneOf "IPv6PrefixDelegation" (boolValues ++ [ "dhcpv6" "static" ]))
+    (assertValueOneOf "IPv6PrefixDelegation" ["static" "dhcpv6" "yes" "false"])
+    (assertByteFormat "IPv6MTUBytes")
     (assertValueOneOf "ActiveSlave" boolValues)
     (assertValueOneOf "PrimarySlave" boolValues)
     (assertValueOneOf "ConfigureWithoutCarrier" boolValues)
+    (assertValueOneOf "IgnoreCarrierLoss" boolValues)
     (assertValueOneOf "KeepConfiguration" (boolValues ++ ["static" "dhcp-on-stop" "dhcp"]))
   ];
 
@@ -397,15 +463,15 @@ let
       "HomeAddress"
       "DuplicateAddressDetection"
       "ManageTemporaryAddress"
-      "PrefixRoute"
+      "AddPrefixRoute"
       "AutoJoin"
     ])
     (assertHasField "Address")
     (assertValueOneOf "PreferredLifetime" ["forever" "infinity" "0" 0])
     (assertValueOneOf "HomeAddress" boolValues)
-    (assertValueOneOf "DuplicateAddressDetection" boolValues)
+    (assertValueOneOf "DuplicateAddressDetection" ["ipv4" "ipv6" "both" "none"])
     (assertValueOneOf "ManageTemporaryAddress" boolValues)
-    (assertValueOneOf "PrefixRoute" boolValues)
+    (assertValueOneOf "AddPrefixRoute" boolValues)
     (assertValueOneOf "AutoJoin" boolValues)
   ];
 
@@ -424,19 +490,24 @@ let
       "IPProtocol"
       "InvertRule"
       "Family"
+      "User"
+      "SuppressPrefixLength"
     ])
     (assertRange "TypeOfService" 0 255)
+    (assertInt "FirewallMark")
     # The following check won't work on nix <= 2.2
     # see https://github.com/NixOS/nix/pull/2378
     #
     # Add this again when we'll have drop the
     # nix < 2.2 support.
     #  (assertRange "FirewallMark" 1 4294967295)
+    (assertMinimum "FirewallMark" 1)
     (assertInt "Priority")
     (assertPort "SourcePort")
     (assertPort "DestinationPort")
     (assertValueOneOf "InvertRule" boolValues)
     (assertValueOneOf "Family" ["ipv4" "ipv6" "both"])
+    (assertRange "SuppressPrefixLength" 0 128)
   ];
 
   checkRoute = checkUnitConfig "Route" [
@@ -455,8 +526,34 @@ let
       "InitialCongestionWindow"
       "InitialAdvertisedReceiveWindow"
       "QuickAck"
+      "FastOpenNoCookie"
+      "TTLPropagate"
       "MTUBytes"
+      "IPServiceType"
+      "MultiPathRoute"
     ])
+    (assertValueOneOf "GatewayOnLink" boolValues)
+    (assertInt "Metric")
+    (assertValueOneOf "IPv6Preference" ["low" "medium" "high"])
+    (assertValueOneOf "Scope" ["global" "site" "link" "host" "nowhere"])
+    (assertValueOneOf "Type" [
+      "unicast"
+      "local"
+      "broadcast"
+      "anycast"
+      "multicast"
+      "blackhole"
+      "unreachable"
+      "prohibit"
+      "throw"
+      "nat"
+      "xresolve"
+    ])
+    (assertValueOneOf "QuickAck" boolValues)
+    (assertValueOneOf "FastOpenNoCookie" boolValues)
+    (assertValueOneOf "TTLPropagate" boolValues)
+    (assertByteFormat "MTUBytes")
+    (assertValueOneOf "IPServiceType" ["CS6" "CS4"])
   ];
 
   checkDhcpV4 = checkUnitConfig "DHCPv4" [
@@ -464,6 +561,7 @@ let
       "UseDNS"
       "RoutesToDNS"
       "UseNTP"
+      "UseSIP"
       "UseMTU"
       "Anonymize"
       "SendHostname"
@@ -482,24 +580,41 @@ let
       "RequestBroadcast"
       "RouteMetric"
       "RouteTable"
+      "RouteMTUBytes"
       "ListenPort"
       "SendRelease"
+      "SendDecline"
+      "BlackList"
+      "RequestOptions"
+      "SendOption"
     ])
     (assertValueOneOf "UseDNS" boolValues)
     (assertValueOneOf "RoutesToDNS" boolValues)
     (assertValueOneOf "UseNTP" boolValues)
+    (assertValueOneOf "UseSIP" boolValues)
     (assertValueOneOf "UseMTU" boolValues)
     (assertValueOneOf "Anonymize" boolValues)
     (assertValueOneOf "SendHostname" boolValues)
     (assertValueOneOf "UseHostname" boolValues)
-    (assertValueOneOf "UseDomains" ["yes" "no" "route"])
+    (assertValueOneOf "UseDomains" (boolValues ++ ["route"]))
     (assertValueOneOf "UseRoutes" boolValues)
     (assertValueOneOf "UseTimezone" boolValues)
-    (assertMinimum "MaxAttempts" 0)
+    (assertValueOneOf "ClientIdentifier" ["mac" "duid" "duid-only"])
+    (assertInt "IAID")
     (assertValueOneOf "RequestBroadcast" boolValues)
+    (assertInt "RouteMetric")
     (assertInt "RouteTable")
+    # The following check won't work on nix <= 2.2
+    # see https://github.com/NixOS/nix/pull/2378
+    #
+    # Add this again when we'll have drop the
+    # nix < 2.2 support.
+    # (assertRange "RouteTable" 0 4294967295)
     (assertMinimum "RouteTable" 0)
+    (assertByteFormat "RouteMTUBytes")
+    (assertPort "ListenPort")
     (assertValueOneOf "SendRelease" boolValues)
+    (assertValueOneOf "SendDecline" boolValues)
   ];
 
   checkDhcpV6 = checkUnitConfig "DHCPv6" [
@@ -533,7 +648,6 @@ let
     (assertValueOneOf "RouterPreference" ["high" "medium" "low" "normal" "default"])
     (assertValueOneOf "EmitDNS" boolValues)
     (assertValueOneOf "EmitDomains" boolValues)
-    (assertMinimum "DNSLifetimeSec" 0)
   ];
 
   checkIpv6Prefix = checkUnitConfig "IPv6Prefix" [
@@ -546,11 +660,8 @@ let
     ])
     (assertValueOneOf "AddressAutoconfiguration" boolValues)
     (assertValueOneOf "OnLink" boolValues)
-    (assertMinimum "PreferredLifetimeSec" 0)
-    (assertMinimum "ValidLifetimeSec" 0)
   ];
 
-
   checkDhcpServer = checkUnitConfig "DHCPServer" [
     (assertOnlyFields [
       "PoolOffset"
@@ -561,23 +672,32 @@ let
       "DNS"
       "EmitNTP"
       "NTP"
+      "EmitSIP"
+      "SIP"
       "EmitRouter"
       "EmitTimezone"
       "Timezone"
+      "SendOption"
     ])
+    (assertInt "PoolOffset")
+    (assertMinimum "PoolOffset" 0)
+    (assertInt "PoolSize")
+    (assertMinimum "PoolSize" 0)
     (assertValueOneOf "EmitDNS" boolValues)
     (assertValueOneOf "EmitNTP" boolValues)
+    (assertValueOneOf "EmitSIP" boolValues)
     (assertValueOneOf "EmitRouter" boolValues)
     (assertValueOneOf "EmitTimezone" boolValues)
   ];
 
-  # .network files have a [Link] section with different options than in .netlink files
+  # .network files have a [Link] section with different options than in .link files
   checkNetworkLink = checkUnitConfig "Link" [
     (assertOnlyFields [
       "MACAddress"
       "MTUBytes"
       "ARP"
       "Multicast"
+      "AllMulticast"
       "Unmanaged"
       "RequiredForOnline"
     ])
@@ -585,8 +705,10 @@ let
     (assertByteFormat "MTUBytes")
     (assertValueOneOf "ARP" boolValues)
     (assertValueOneOf "Multicast" boolValues)
+    (assertValueOneOf "AllMulticast" boolValues)
     (assertValueOneOf "Unmanaged" boolValues)
     (assertValueOneOf "RequiredForOnline" (boolValues ++ [
+      "missing"
       "off"
       "no-carrier"
       "dormant"
@@ -598,7 +720,6 @@ let
     ]))
   ];
 
-
   commonNetworkOptions = {
 
     enable = mkOption {
