From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add socket-based IPFS support
Date: Thu, 11 Jun 2020 22:57:05 +0000
Message-ID: <90157.rc439115008@nixpkgs.nixlore.dev>
In-Reply-To: <90157.rc439094387@nixpkgs.nixlore.dev>
References: <90157@nixpkgs.nixlore.dev> <90157.rc439094387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90157#discussion_r439115008
X-GitHub-Login: matthewbauer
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

how does it choose which one to use?
