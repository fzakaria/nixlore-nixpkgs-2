From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Wed, 14 Dec 2022 22:46:04 +0000
Message-ID: <203011.rc1049045464@nixpkgs.nixlore.dev>
In-Reply-To: <203011.rc1048996944@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.rc1048996944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1049045464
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

```suggestion
            fib saddr . mark ${optionalString (cfg.checkReversePath == "strict") ". iif"} oif ${if cfg.checkReversePath == "strict" then "eq 0" else "exists"} accept
```
