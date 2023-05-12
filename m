From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall-nftables: unbreak IPv6
Date: Fri, 12 May 2023 17:05:25 +0000
Message-ID: <231505.patch.b6cd4a873d78@nixpkgs.nixlore.dev>
In-Reply-To: <231505@nixpkgs.nixlore.dev>
References: <231505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231505/commits/b6cd4a873d7831be915784b174f35ec7c0e8ad25
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, (at least) ICMPv6 router advertisements fall through
the `ct state vmap { … }` statement that should in theory be
exhaustive, so the input-allow chain which would accept it is never
reached, the message is dropped, and IPv6 is very broken as a result.

Instead of attempting to match on connection tracking state
exhaustively, let the cases to be handled by the input-allow chain fall
through and then unconditionally jump to it directly afterwards. This
seems to work in all cases, including ICMPv6 router advertisements, and
IPv6 works properly again.
---
 nixos/modules/services/networking/firewall-nftables.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 452dd97d89d2..e162bf8b2890 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -93,14 +93,12 @@ in
 
           ${optionalString (ifaceSet != "") ''iifname { ${ifaceSet} } accept comment "trusted interfaces"''}
 
-          # Some ICMPv6 types like NDP is untracked
           ct state vmap {
             invalid : drop,
             established : accept,
             related : accept,
-            new : jump input-allow,
-            untracked: jump input-allow,
           }
+          jump input-allow
 
           ${optionalString cfg.logRefusedConnections ''
             tcp flags syn / fin,syn,rst,ack log level info prefix "refused connection: "
