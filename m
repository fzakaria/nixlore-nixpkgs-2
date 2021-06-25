From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Fri, 25 Jun 2021 22:17:42 +0000
Message-ID: <128014.rc659063598@nixpkgs.nixlore.dev>
In-Reply-To: <128014.rc658621468@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev> <128014.rc658621468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#discussion_r659063598
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -213,6 +227,48 @@ let
> [...]
> +          to the <option>networking.wireguard.listenPort</option>
> +          of the announcing peer, they receive from this peer the endpoints to reach
> +          the other peers behind a NAT, and except for symmetric NAT,
> +          UDP hole punching enables them to establish a direct WireGuard tunnel between them.
> +        '';
> +        addr = mkOption {
> +          type = types.str;
> +          default = head (builtins.match "^\([^/]*\).*$" (head (config.allowedIPs)));

Sorry, I did know using `default` like this is a problem but forgot to fix it. Thanks!
