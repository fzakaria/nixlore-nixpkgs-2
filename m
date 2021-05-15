From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Sat, 15 May 2021 08:15:13 +0000
Message-ID: <119286.rc632914465@nixpkgs.nixlore.dev>
In-Reply-To: <119286.rc625175196@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.rc625175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r632914465
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -95,25 +95,84 @@ rec {
> [...]
> +       `generator` over the domain ((domain of `list`) union `range 0 count`).
> +       Function `(elemAt list) :: n -> a` provides the same interface as
> +       `generator`.
> +    */
> +    let
> +      # View `list` as a memoization.
> +      # `nToE` maps `n` (a `list` index) to `e` (a `list` element). Memoized.
> +      nToE = elemAt list;

`elemAt list n` doesn't allocate a thunk in the middle, despite being equivalent to `(elemAt list) n`?
