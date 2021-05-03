From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Mon, 03 May 2021 15:38:39 +0000
Message-ID: <119286.rc625175196@nixpkgs.nixlore.dev>
In-Reply-To: <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r625175196
X-GitHub-Login: infinisil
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

Defining these `elemAt` functions doesn't do anything to memoize individual elements. You can inline this function to save a thunk allocation and some mental capacity. Same with `nToKeep`, `keptNToNKept` and `eAt`.
