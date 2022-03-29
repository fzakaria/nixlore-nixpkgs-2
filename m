From: "Joel Rivera" <rivera@joel.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces-systemd: exclude default gateway route for bridged interfaces
Date: Tue, 29 Mar 2022 03:21:35 +0000
Message-ID: <166179.patch.d2553e0561eb@nixpkgs.nixlore.dev>
In-Reply-To: <166179@nixpkgs.nixlore.dev>
References: <166179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166179/commits/d2553e0561eb7c9d226842329ffcda9dfef403d1
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the default route gets defined systemd would try to verify that the interface
is online, resulting in a failure because the interface would never have an address.
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 8654539b6629..99dfdd5cbc2d 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -174,6 +174,9 @@ in
           nameValuePair "40-${bi}" (mkMerge [ (genericNetwork (mkOverride 999)) {
             DHCP = mkOverride 0 (dhcpStr false);
             networkConfig.Bridge = name;
+            # define an empty route attribute to exclude any defaultGateway config
+            # for the ensalved interfaces to the bridge
+            routes = mkOverride 0 [];
           } ])));
       })))
       (mkMerge (flip mapAttrsToList cfg.bonds (name: bond: {
