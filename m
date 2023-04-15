From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubo: improve API access
Date: Sat, 15 Apr 2023 19:06:53 +0000
Message-ID: <226288.rc1167626230@nixpkgs.nixlore.dev>
In-Reply-To: <226288.patch.f2be3ae30d96@nixpkgs.nixlore.dev>
References: <226288@nixpkgs.nixlore.dev> <226288.patch.f2be3ae30d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226288#discussion_r1167626230
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -154,13 +182,18 @@ in
> [...]
> +                To allow the ipfs CLI tools to communicate with the daemon over that socket,
> +                add your user to the correct group, e.g. `users.users.alice.extraGroups = [ config.services.kubo.group ];`
> +              '';
>              };
>  
>              Addresses.Gateway = mkOption {
> -              type = types.str;
> +              type = types.oneOf [ types.str (types.listOf types.str) ];

I would consider deprecating the non-list version so we can remove it later.
