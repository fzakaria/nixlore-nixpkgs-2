From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add socket-based IPFS support
Date: Fri, 12 Jun 2020 00:00:56 +0000
Message-ID: <90157.rc439133236@nixpkgs.nixlore.dev>
In-Reply-To: <90157.rc439094387@nixpkgs.nixlore.dev>
References: <90157@nixpkgs.nixlore.dev> <90157.rc439094387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90157#discussion_r439133236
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

(we discussed offline, but for posterity, the server will listen for all 3.)
