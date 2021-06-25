From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Fri, 25 Jun 2021 09:19:28 +0000
Message-ID: <128014.rc658621468@nixpkgs.nixlore.dev>
In-Reply-To: <128014.patch.f98486028202@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev> <128014.patch.f98486028202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#discussion_r658621468
X-GitHub-Login: Ma27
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

This should be done via `mkDefault` in the `config` block, otherwise you'll have to rebuild the manual every time when one of these settings change. You may want to use `defaultText` to indicate that a default exists though.
