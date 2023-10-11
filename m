From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Wed, 11 Oct 2023 10:32:22 +0000
Message-ID: <257356.rc1354644550@nixpkgs.nixlore.dev>
In-Reply-To: <257356.rc1344835057@nixpkgs.nixlore.dev>
References: <257356@nixpkgs.nixlore.dev> <257356.rc1344835057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356#discussion_r1354644550
X-GitHub-Login: roberth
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

In math it's easy to invoke a somewhat implicitly defined "universe" set. Us finite mortals would have to make that explicit, which is another way to land on `a -> List a -> a` whereas @fricklerhandwerk seems to have arrived through `NonEmptyList a -> a`.
