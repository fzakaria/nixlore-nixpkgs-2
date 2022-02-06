From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: use ipfs config replace
Date: Sun, 06 Feb 2022 13:45:45 +0000
Message-ID: <158348.rc800182226@nixpkgs.nixlore.dev>
In-Reply-To: <158348.patch.97f809dc87f7@nixpkgs.nixlore.dev>
References: <158348@nixpkgs.nixlore.dev> <158348.patch.97f809dc87f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158348#discussion_r800182226
X-GitHub-Login: kevincox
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

Can this be done with a process substitution `<(...)` rather than a temp file?
