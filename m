From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Fri, 04 Aug 2023 15:10:35 +0000
Message-ID: <242695.rc1284544748@nixpkgs.nixlore.dev>
In-Reply-To: <242695.rc1270500431@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.rc1270500431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1284544748
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -336,6 +336,37 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +  Laws:
> +
> +  - Splitting a subpath into components and [joining](#function-library-lib.path.subpath.join) the components gives the same subpath but [normalised](#function-library-lib.path.subpath.normalise):
> +
> +        subpath.join (subpath.components s) == subpath.normalise s
> +
> +  Type:
> +    subpath.components :: String -> [ String ]

Ah I get it now, if both list values and types use the same syntax it's ambiguous and confusing. `[ x ]` could either be a single-value list with the element `x`, or if `x` is a type the type of a list of `x`'s. In comparison `[ x y ]` can only be one.

So using `List x` for the type and `[ ... ]` for values disambiguates them better
