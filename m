From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Tue, 03 Oct 2023 22:49:07 +0000
Message-ID: <257356.rc1344835057@nixpkgs.nixlore.dev>
In-Reply-To: <257356.patch.389be8db8159@nixpkgs.nixlore.dev>
References: <257356@nixpkgs.nixlore.dev> <257356.patch.389be8db8159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356#discussion_r1344835057
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -138,6 +138,33 @@ Arguments:
> [...]
> +- (+) There is no known use case for such a function, it can be added later if a use case arises
> +- (+) There is no suitable return value for `intersections [ ]`, see also "Nullary intersections" [here](https://en.wikipedia.org/w/index.php?title=List_of_set_identities_and_relations&oldid=1177174035#Definitions)
> +  - (-) Could throw an error for that case
> +  - (-) Create a special value to represent "all the files" and return that
> +    - (+) Such a value could then not be used with `fileFilter` unless the internal representation is changed considerably
> +  - (-) Could return the empty file set
> +    - (+) This would be wrong in set theory
> +- (-) Inconsistent with `union` and `unions`

@roberth @fricklerhandwerk This PR isn't done yet, but I wonder what you think of this design decision.

It's an interesting duality:
- Union is mostly needed between _many_ file sets (e.g. combining together the exact files you need)
- Intersection is mostly needed between _few_ file sets (e.g. limiting the selected files to some directory)

We might really only need `unions` (taking a list) and `intersection` (binary operation).
`union` (binary operation) doesn't seem that important, but I can imagine some situations where it could be useful and we have it already.

Notably Haskell's [`Data.Set`](https://hackage.haskell.org/package/containers-0.6.7/docs/Data-Set.html#g:7) also provides `union`, `unions`, `intersection` but no `intersections` (there is one, but it's [in `Data.Set.Internal`](https://hackage.haskell.org/package/containers-0.6.7/docs/Data-Set-Internal.html#v:intersections)).
