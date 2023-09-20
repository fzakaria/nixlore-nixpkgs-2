From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 11:37:35 +0000
Message-ID: <255086.rc1331498769@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327329898@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331498769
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

I might have been unclear with my suggestion. I meant to construct the type as

```nix
coercedTo
  (listOf package)
  pkgsToAttrs
  (attrsOf t)
```

where `t` is the logic below, except treating a single package at a time.

The issue you're describing seems to be about `pkgsToAttrs`, which I didn't mean to touch.
