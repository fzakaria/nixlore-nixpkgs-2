From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 14:01:48 +0000
Message-ID: <255086.rc1331685253@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327329898@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331685253
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,97 @@ with lib;
> [...]
> +      drvToAttrsFolder = acc: drv: lib.recursiveUpdate acc (drvToAttrs drv);
> +
> +      pkgsToAttrs = lib.foldl' drvToAttrsFolder {};
> +    in
> +    types.coercedTo
> +      (types.listOf types.package)
> +      pkgsToAttrs
> +      (types.coercedTo

It's not the module author, it's the attribute name in `pkgs`.

The point is that without renaming, we cannot get a stable interface for overriding, since the name in the final attrset will depend on how the package was added, which means that stuff breaks when people migrate from the list syntax to the attrset syntax.
