From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add socket-based IPFS support
Date: Thu, 11 Jun 2020 21:56:45 +0000
Message-ID: <90157.rc439094387@nixpkgs.nixlore.dev>
In-Reply-To: <90157.patch.2c2f6c0b381a@nixpkgs.nixlore.dev>
References: <90157@nixpkgs.nixlore.dev> <90157.patch.2c2f6c0b381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90157#discussion_r439094387
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -251,34 +198,61 @@ in {
> [...]
> +              ''
> +                read value <<EOF
> +                ${builtins.toJSON value}
> +                EOF
> +                ipfs --local config --json "${concatStringsSep "." path}" "$value"
> +              '')
> +              ({ Addresses.API = cfg.apiAddress;
> +                 Addresses.Gateway = cfg.gatewayAddress;

https://github.com/ipfs/go-ipfs/blob/master/docs/config.md#addressesapi so all these can in fact be lists of addreses, which is good for when we want to do unix domain socket and tcp
