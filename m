From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 14:27:46 +0000
Message-ID: <135494.rc694905756@nixpkgs.nixlore.dev>
In-Reply-To: <135494.rc694595059@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev> <135494.rc694595059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#discussion_r694905756
X-GitHub-Login: polykernel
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

I considered using `foldl`, but since `foldl'` is strict in both arguments, it will lose the short circuit property. Maybe I can somehow wrap the accumulator so it isn't reduced to NF, but I am not sure how to accomplish this. 

I think this can be done by passing a "tuple" or functor to `foldl'` to emulate what is done currently with the extra attr formal argument but it adds needless complexity.
