From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: honor search domains in network config
Date: Sun, 12 Jun 2022 23:52:48 +0000
Message-ID: <177448.patch.2d8c662692ca@nixpkgs.nixlore.dev>
In-Reply-To: <177448@nixpkgs.nixlore.dev>
References: <177448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177448/commits/2d8c662692ca0200ac456c16325acd46ebb8663e
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While these settings are honored by some of the older networking mechanisms,
systemd-networkd loads it up into `networkConfig` but doesn't actively use it.
This rectifies that.

`domains` is populated by `config.networking.search`, and `Domains=` is the
right networkd setting per the documentation (excerpt from `systemd.network`
man page):

> the domains without the [~] prefix are called "search domains"
---
 .../tasks/network-interfaces-systemd.nix       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 1657fabcd9b1..194be46612f3 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -95,7 +95,11 @@ in
           DHCP = "yes";
           linkConfig.RequiredForOnline =
             lib.mkDefault config.systemd.network.wait-online.anyInterface;
-          networkConfig.IPv6PrivacyExtensions = "kernel";
+          networkConfig = {
+            IPv6PrivacyExtensions = "kernel";
+          } // optionalAttrs (domains != []) {
+            Domains = concatStringsSep " " domains;
+          };
         };
         networks."99-wireless-client-dhcp" = lib.mkIf cfg.useDHCP {
           # Like above, but this is much more likely to be correct.
@@ -103,7 +107,11 @@ in
           DHCP = "yes";
           linkConfig.RequiredForOnline =
             lib.mkDefault config.systemd.network.wait-online.anyInterface;
-          networkConfig.IPv6PrivacyExtensions = "kernel";
+          networkConfig = {
+            IPv6PrivacyExtensions = "kernel";
+          } // optionalAttrs (domains != []) {
+            Domains = concatStringsSep " " domains;
+          };
           # We also set the route metric to one more than the default
           # of 1024, so that Ethernet is preferred if both are
           # available.
@@ -189,7 +197,11 @@ in
                   TTLPropagate = route.options.ttl-propagate == "enabled";
                 };
             });
-          networkConfig.IPv6PrivacyExtensions = "kernel";
+          networkConfig = {
+            IPv6PrivacyExtensions = "kernel";
+          } // optionalAttrs (i ? domains) {
+            Domains = concatStringsSep " " i.domains;
+          };
           linkConfig = optionalAttrs (i.macAddress != null) {
             MACAddress = i.macAddress;
           } // optionalAttrs (i.mtu != null) {
