From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: Short-circuit unmatchedDefns when configs is empty
Date: Wed, 03 Nov 2021 17:31:45 +0000
Message-ID: <144022.rc742179561@nixpkgs.nixlore.dev>
In-Reply-To: <144022.patch.844a9e746f92@nixpkgs.nixlore.dev>
References: <144022@nixpkgs.nixlore.dev> <144022.patch.844a9e746f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022#discussion_r742179561
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -430,10 +430,16 @@ rec {
>  
>        # an attrset 'name' => list of unmatched definitions for 'name'
>        unmatchedDefnsByName =
> -        # Propagate all unmatched definitions from nested option sets
> -        mapAttrs (n: v: v.unmatchedDefns) resultsByName
> -        # Plus the definitions for the current prefix that don't have a matching option
> -        // removeAttrs defnsByName' (attrNames matchedOptions);
> +        if configs == []

I think this could even be lifted up one level to the `unmatchedDefns` definition
