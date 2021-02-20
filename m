From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sat, 20 Feb 2021 21:26:15 +0000
Message-ID: <106983.rc579711145@nixpkgs.nixlore.dev>
In-Reply-To: <106983.rc579584021@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev> <106983.rc579584021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#discussion_r579711145
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -0,0 +1,198 @@
> [...]
> +        description = ''
> +          Additional arguments passed to Go Ethereum.
> +        '';
> +        default = "";
> +      };
> +
> +      package = mkOption {
> +        default = pkgs.go-ethereum;

Looking at [other distros](https://repology.org/project/go:ethereum/versions) there seems to be no consesus if the package should be called geth or go-ethereum.

However I think we should name the service `geth` as that is the name you find in almost all guides including a popular [eth2 staking guide](https://someresat.medium.com/guide-to-staking-on-ethereum-2-0-ubuntu-lighthouse-41de20513b12). I think this is what most people expect.

I would rather propose that we rename the package to `geth` to make it more consistent.
