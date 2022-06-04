From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP
Date: Sat, 04 Jun 2022 17:47:47 +0000
Message-ID: <176274.patch.891c7dc41d4d@nixpkgs.nixlore.dev>
In-Reply-To: <176274@nixpkgs.nixlore.dev>
References: <176274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176274/commits/891c7dc41d4d6c18325be79784479000d8114d0d
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dhcpd.nix b/nixos/modules/services/networking/dhcpd.nix
index 49950efc0a1b..9df0424e4c61 100644
--- a/nixos/modules/services/networking/dhcpd.nix
+++ b/nixos/modules/services/networking/dhcpd.nix
@@ -49,7 +49,8 @@ let
         "dhcpd${postfix}" = {
           description = "DHCPv${postfix} server";
           wantedBy = [ "multi-user.target" ];
-          after = [ "network.target" ];
+          after = [ "network.target" (mkIf config.services.bind.enable "bind.service") ];
+
 
           preStart = "touch ${leaseFile}";
           serviceConfig = {
@@ -63,6 +64,10 @@ let
               "CAP_NET_RAW"          # to send ICMP messages
               "CAP_NET_BIND_SERVICE" # to bind on DHCP port (67)
             ];
+
+            # allow dhcpd to update records on bind
+            BindReadOnlyPaths = mkIf config.services.bind.enable [ "/etc/bind/rndc.key" ];
+
             StateDirectory   = "dhcpd${postfix}";
             RuntimeDirectory = "dhcpd${postfix}";
             PIDFile = "/run/dhcpd${postfix}/dhcpd.pid";
