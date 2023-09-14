From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:34:21 +0000
Message-ID: <255086.rc1325962276@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325914712@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325914712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325962276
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

~~Yeah, I still doubt that anyone directly consumes this option since `system.path` is almost always what you'd want instead, but I guess it wouldn't hurt to add `apply`, but I'm not too familiar with it so I'll need to check that out.~~

I'd like to avoid introducing a new option since it makes things even more complex, and might require people to understand a lot of internals to understand how to override a package on the system path.
