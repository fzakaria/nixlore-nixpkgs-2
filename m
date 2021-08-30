From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: run profile applications offline
Date: Mon, 30 Aug 2021 01:15:12 +0000
Message-ID: <136128.rc698104377@nixpkgs.nixlore.dev>
In-Reply-To: <136128.patch.8f36abb5288b@nixpkgs.nixlore.dev>
References: <136128@nixpkgs.nixlore.dev> <136128.patch.8f36abb5288b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136128#discussion_r698104377
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -226,8 +226,8 @@ in {
>              ${optionalString (! cfg.localDiscovery) "--profile=server"}
>          else
>            ${if cfg.localDiscovery
> -            then "ipfs config profile apply local-discovery"
> -            else "ipfs config profile apply server"
> +            then "ipfs --offline config profile apply local-discovery"
> +            else "ipfs --offline config profile apply server"

Nit: it is probably better to unify these lines and just make the profile itself variable. That also makes it move obvious at a quick glance that we always apply a profile here.
