From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Fri, 25 Jun 2021 00:51:14 +0000
Message-ID: <128014.rc658378274@nixpkgs.nixlore.dev>
In-Reply-To: <128014.patch.f98486028202@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev> <128014.patch.f98486028202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#discussion_r658378274
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -419,6 +483,116 @@ let
> [...]
> +          }
> +          (mkIf (interfaceCfg.interfaceNamespace != null)
> +            { NetworkNamespacePath = "/var/run/netns/${interfaceCfg.interfaceNamespace}"; })
> +        ];
> +
> +        # Query the peer announcing other peers,
> +        # for setting the current endpoint of all configured peers.
> +        script = ''

This is some nontrivial level of bash and quoting.

Given that Wireguard is highly security relevant, would you be up for doing the same in a safer-by-default script like Python instead?
