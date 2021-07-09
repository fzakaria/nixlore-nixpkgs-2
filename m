From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tayga: init
Date: Fri, 09 Jul 2021 20:33:25 +0000
Message-ID: <129390.rc667197214@nixpkgs.nixlore.dev>
In-Reply-To: <129390.patch.e5be7fdeb9d3@nixpkgs.nixlore.dev>
References: <129390@nixpkgs.nixlore.dev> <129390.patch.e5be7fdeb9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129390#discussion_r667197214
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -0,0 +1,122 @@
> [...]
> +let
> +  cfg = config.services.networking.tayga;
> +
> +  # Converts an address set to a string
> +  strAddr = addr: "${addr.address}/${toString addr.prefixLength}";
> +
> +  configFile = pkgs.writeText "tayga.conf" ''
> +    tun-device nat64

Can you put the interface name in a separate variable?
