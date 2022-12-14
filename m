From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Wed, 14 Dec 2022 21:39:50 +0000
Message-ID: <203011.rc1048996944@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1048996944
X-GitHub-Login: ncfavier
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

Are you sure this is correct? If I understand https://wiki.nftables.org/wiki-nftables/index.php/Matching_routing_information correctly, we should replace `exists` with `eq 0` for strict checking. I don't fully understand what adding `iif` to the lookup does though.
