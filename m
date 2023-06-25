From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Sun, 25 Jun 2023 13:49:44 +0000
Message-ID: <239722.rc1241186661@nixpkgs.nixlore.dev>
In-Reply-To: <239722.patch.66261e996125@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.patch.66261e996125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1241186661
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,32 @@ rec {
>     */
>    unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
>  
> +
> +  /* Check if list contains only unique elements. O(n) complexity.

absolutely not, attrset merge *alone* is `O(n)`. this entire function is unreasonably specialized to uniquely stringifyable things; we'd be much better off with an `allUniqueBy` that's basically a sort by a provided predicate followed by a foldl to check for uniqueness (and that bit can be easily stolen and adapted from `unique` just above). `allUnique` as a partial application with `lessThan` is fine in that case, but not as the basse implementation
