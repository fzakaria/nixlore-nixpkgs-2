From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 17:04:40 +0000
Message-ID: <255086.rc1326281972@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325914712@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325914712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1326281972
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

I've added an apply, this seems to work nicely, thanks for the suggestion!
