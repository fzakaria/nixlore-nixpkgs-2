From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewall: support multicast
Date: Mon, 01 Feb 2021 08:59:07 +0000
Message-ID: <111531.patch.737253f9d884@nixpkgs.nixlore.dev>
In-Reply-To: <111531@nixpkgs.nixlore.dev>
References: <111531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111531/commits/737253f9d884e1339ade8b1ce1ae4a03a6d6f9a1
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/firewall.nix  | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index cdc3a172ea70..fa37b43f77cc 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -179,9 +179,15 @@ let
       ) cfg.allowedUDPPortRanges
     ) allInterfaces)}
 
-    # Accept IPv4 multicast.  Not a big security risk since
-    # probably nobody is listening anyway.
-    #iptables -A nixos-fw -d 224.0.0.0/4 -j nixos-fw-accept
+    ${optionalString cfg.allowBroadcast ''
+      # Accept broadcast.
+      ip46tables -A nixos-fw -m pkttype --pkt-type broadcast -j nixos-fw-accept
+    ''}
+
+    ${optionalString cfg.allowMulticast ''
+      # Accept multicast.
+      ip46tables -A nixos-fw -m pkttype --pkt-type multicast -j nixos-fw-accept
+    ''}
 
     # Optionally respond to ICMPv4 pings.
     ${optionalString cfg.allowPing ''
@@ -402,6 +408,24 @@ in
           '';
       };
 
+      allowBroadcast = mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          ''
+            Whether to allow broadcast traffic.
+          '';
+      };
+
+      allowMulticast = mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          ''
+            Whether to allow multicast traffic.
+          '';
+      };
+
       pingLimit = mkOption {
         type = types.nullOr (types.separatedString " ");
         default = null;
