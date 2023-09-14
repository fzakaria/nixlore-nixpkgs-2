From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:28:29 +0000
Message-ID: <255086.rc1325953967@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325914712@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325914712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325953967
X-GitHub-Login: infinisil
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

Oh right, then the list merging function would be used..

Fair enough, we can't do it that way, but I think we should still preserve backwards-compatibility with e.g. `apply = attrValues` (maybe a rare case where `apply` is justified). There could be a lot of third-party uses of it which we can't know about.

Alternatively we could introduce a `environment.systemPackageAttrs` or so.
