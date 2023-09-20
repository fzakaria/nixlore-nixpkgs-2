From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 15:58:54 +0000
Message-ID: <255086.rc1331868638@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327329898@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331868638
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

> It's not the module author, it's the attribute name in `pkgs`.

Only if the module author insists on using `inherit`.



> since the name in the final attrset will depend on how the package was added, which means that stuff breaks when people migrate from the list syntax to the attrset syntax.

Not if you assign an arbitrary name like the drv hash in case of a list. That way overriding is unusable, which is fine because for reliable overridability you need to have an explicit attribute name, ie not using the list syntax.
Supporting overriding on definitions that use list syntax seems like a fool's errand, and I think that's where we've disagreed.
