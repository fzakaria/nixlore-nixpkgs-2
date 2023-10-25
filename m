From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Wed, 25 Oct 2023 18:40:47 +0000
Message-ID: <259065.rc1372178064@nixpkgs.nixlore.dev>
In-Reply-To: <259065.rc1369895853@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.rc1369895853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1372178064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -638,4 +638,66 @@ rec {
> [...]
> +            fileset2._internalBaseComponents
> +        );
> +
> +      # The filesetTree's need to have the same base path in order to be able to compute the difference between them.
> +      tree2 =
> +        if commonBaseComponentsLength == length fileset1._internalBaseComponents then
> +          # The common prefix is the same as the first path, so the second path is equal or longer.
> +          # We need to shorten the second arguments tree to the same base path as the first one

Same as the tree of the negative file set, but with the same base path as the positive file set, such that they are comparable and can be operated on.

E.g. if you have `difference /foo /foo/bar`, the common path would be `/foo`, meaning the first branch applies.

It then takes the negative file set, `(base: /foo/bar, tree: "directory")` in this case, and shortens the base to `/foo` instead, such that you get `(base: /foo, tree: { bar = "directory"; })`. `tree2` here only contains the tree part though, so `{ bar = "directory"; }`.

Now we have two trees, `"directory"` from the positive file set, and `{ bar = "directory"; }` from the negative file set, that have the same base `/foo`, so they can be operated on, and it matches the base path that the result should have.

I'll put something like this in the code docs, and I'll improve the variable name, `negativeTreeWithPositiveBasePath` or so (maybe shorter :P)
