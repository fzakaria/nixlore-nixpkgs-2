From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 13:35:07 +0000
Message-ID: <255086.rc1331645113@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327329898@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331645113
X-GitHub-Login: roberth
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

> as `{ inherit (pkgs) hello; }` uses the attribute name (usually `pname`)

Why would it do that? This is `{ hello = pkgs.hello; }` where the first `hello` is provided by the module author. That's as stable as it gets. (I'd recommend against `inherit` syntax here, but that's besides the point)

> we cannot rename

We don't need to rename anything. Let the module author write the correct name. That's the only way we don't accidentally use bad data.
