From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Sat, 26 Jun 2021 02:03:26 +0000
Message-ID: <128014.rc659103918@nixpkgs.nixlore.dev>
In-Reply-To: <128014.rc658378274@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev> <128014.rc658378274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#discussion_r659103918
X-GitHub-Login: ju1m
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

Sorry, I am no Pythoner, I personnaly would not be able to produce something more secure than this Bash script, in which I see no obvious problem.

AFAIU, because the Bash script is initiating the connection, inside the WireGuard tunnel, and only to the first hop, the input validation is not needed from a security point of view (unless the announcing peer is itself compromised). If that's correct, then that validation is here only from a feature point of view (updating only the peers configured in the peers' NixOS and not all those known by the announcing peer).
But feel free to point out if I'm mistaken or forgetting something here.

I have added timeouting (`-t`) and input limiting (`-n`) flags to the `read` in order to be more resilient/sane, but this is likely useless.
