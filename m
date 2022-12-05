From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow rpfilter spoofing on the trusted interfaces
Date: Mon, 05 Dec 2022 18:26:45 +0000
Message-ID: <204666.patch.9f413bb3b048@nixpkgs.nixlore.dev>
In-Reply-To: <204666@nixpkgs.nixlore.dev>
References: <204666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204666/commits/9f413bb3b04814c37e04b4ddcde285ad2cd1dc2b
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If an interface is trusted, we should allow it to spoof reverse path
too, if needed.

Signed-off-by: Vladimir Pouzanov <farcaller@gmail.com>
---
 nixos/modules/services/networking/firewall.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 27119dcc57c5..74971ac23c49 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -125,6 +125,11 @@ let
       # Allows this host to act as a DHCPv4 server
       iptables -t mangle -A nixos-fw-rpfilter -s 0.0.0.0 -d 255.255.255.255 -p udp --sport 68 --dport 67 -j RETURN
 
+      # Allows spoofers on the trusted interfaces
+      ${flip concatMapStrings cfg.trustedInterfaces (iface: ''
+        ip46tables -t mangle -A nixos-fw-rpfilter -i ${iface} -j RETURN
+      '')}
+
       ${optionalString cfg.logReversePathDrops ''
         ip46tables -t mangle -A nixos-fw-rpfilter -j LOG --log-level info --log-prefix "rpfilter drop: "
       ''}
