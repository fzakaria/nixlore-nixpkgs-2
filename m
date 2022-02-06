From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: use ipfs config replace
Date: Sun, 06 Feb 2022 20:45:03 +0000
Message-ID: <158348.rc800230909@nixpkgs.nixlore.dev>
In-Reply-To: <158348.rc800182226@nixpkgs.nixlore.dev>
References: <158348@nixpkgs.nixlore.dev> <158348.rc800182226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158348#discussion_r800230909
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -260,24 +260,20 @@ in
> [...]
> +              escapeShellArg (builtins.toJSON ({
> +                Addresses.API = cfg.apiAddress;
> +                Addresses.Gateway = cfg.gatewayAddress;
> +                Addresses.Swarm = cfg.swarmAddress;
> +              } // cfg.extraConfig))
> +            } \
> +          > "$new_config"
> +        ipfs --offline config replace "$new_config"

You're right, apparently ipfs can read from stdin.
