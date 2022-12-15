From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 15 Dec 2022 01:54:15 +0000
Message-ID: <203011.rc1049137224@nixpkgs.nixlore.dev>
In-Reply-To: <203011.rc1048996944@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.rc1048996944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1049137224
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

`exists` is a boolean type in nftables (https://man.archlinux.org/man/extra/nftables/nft.8.en#BOOLEAN_TYPE). Here it’s used to check if the reverse route exists (same as `!= 0`).

Adding `iif` to the lookup will check if the interface that the packet is received on is on the reverse route, which is defined as strict reverse path forwarding in rfc3704.

`iptables-translate` can translate some iptables expression to nftables. e.g.
```
$ iptables-translate -t mangle -A nixos-fw-rpfilter -m rpfilter --validmark -j RETURN
nft add rule ip mangle nixos-fw-rpfilter fib saddr . mark . iif oif != 0 counter return
```
