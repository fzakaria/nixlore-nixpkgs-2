From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 07:55:46 +0000
Message-ID: <135494.rc694595059@nixpkgs.nixlore.dev>
In-Reply-To: <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev> <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#discussion_r694595059
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -22,12 +22,14 @@ rec {
> [...]
> +    let
> +      len = length attrPath;
> +      getDepth = n: attr:
> +        if n == len then attr
> +        else if attr ? ${elemAt attrPath n}
> +        then getDepth (n + 1) attr.${elemAt attrPath n}
> +        else default;
> +    in getDepth 0 e;

You could eta reduce the `e` away; just remove e from the param list at the start and remove it here. 
```
e: f e = f
```
It will save a few calls and envs.
