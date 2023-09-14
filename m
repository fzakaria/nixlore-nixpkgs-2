From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:13:51 +0000
Message-ID: <255086.rc1325933383@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325914712@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325914712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325933383
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -6,6 +6,34 @@
> [...]
> +        };
> +    in
> +    ps: lib.listToAttrs (map mkEntry ps);
> +
> +  packagesByPrio = types.coercedTo
> +    (types.listOf types.packageByPrio)
> +    pkgsToAttrs
> +    (types.attrsOf (types.submodule ( { lib, ... }: {

But if we coerce in the other direction, then we lose all the benefit, since then we still end up with a list and we are in the same situation as today.

~~In the whole of nixpkgs, there was only one place where the value of `environment.systemPackages` is used (in the same module where the option is being defined), but it is being set from everywhere. And I also expect to see the same in peoples configs, that people just set packages but don't use the resulting value themselves.
If they'd use any value, it'd be `system.path`, but that one is still a list as it is derived from `systemPackages`.~~

So I think what we want is that the actual value of the option is always an attrset, so that we can have the overrides and such, but maintain the possibility of setting the option using a list, to maintain backwards compat, which is what the current type does.
