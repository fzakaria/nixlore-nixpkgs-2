From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 15 Dec 2022 02:11:23 +0000
Message-ID: <203011.rc1049146144@nixpkgs.nixlore.dev>
In-Reply-To: <203011.rc1048996944@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.rc1048996944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1049146144
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -0,0 +1,167 @@
> [...]
> +      table inet nixos-fw {
> +
> +        ${optionalString (cfg.checkReversePath != false) ''
> +          chain rpfilter {
> +            type filter hook prerouting priority mangle + 10; policy drop;
> +
> +            meta nfproto ipv4 udp sport . udp dport { 67 . 68, 68 . 67 } accept comment "DHCPv4 client/server"
> +            fib saddr . mark ${optionalString (cfg.checkReversePath != "loose") ". iif"} oif exists accept

The value of `oif` in `fib` expressions can be zero or the output interface index. Zero here means no route is found.

So we use `exists`/`ne 0`/`!= 0` to accept legitimate packets and set the policy of the chain to drop.

And `true` in `checkReversePath` indicates `"strict"`. So we should check `!= "loose"` instead of `== "strict"`.
