From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Tue, 13 Apr 2021 11:38:12 +0000
Message-ID: <119286.rc612366801@nixpkgs.nixlore.dev>
In-Reply-To: <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r612366801
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -641,8 +677,19 @@ rec {
> [...]
> +
> +     Type: fastUnique :: (a -> a -> bool) -> [a] -> [a]
> +
> +     Example:
> +       fastUnique (a: b: a < b) [ 3 2 3 4 ]
> +       => [ 2 3 4 ]
> +  */
> +  fastUnique = comparator: list: uniq (sort comparator list);

I think we can have a more generic form by implementing this with
```nix
comparator: list: uniqBy (a: b: ! comparator a b) (sort comparator list)
```
This works because `uniqBy`'s predicate is only ever called on increasing list values, which are sorted already (aka `a <= b`). With the additional check `! a < b` we can then ensure that they're equal.
