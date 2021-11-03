From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: Short-circuit unmatchedDefns when configs is empty
Date: Wed, 03 Nov 2021 18:22:37 +0000
Message-ID: <144022.rc742219044@nixpkgs.nixlore.dev>
In-Reply-To: <144022.rc742179561@nixpkgs.nixlore.dev>
References: <144022@nixpkgs.nixlore.dev> <144022.rc742179561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022#discussion_r742219044
X-GitHub-Login: roberth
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

Done. Will save another few thunks and such.
