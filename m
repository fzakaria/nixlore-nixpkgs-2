From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.removePrefix`: init
Date: Wed, 21 Jun 2023 15:21:18 +0000
Message-ID: <238013.rc1237188536@nixpkgs.nixlore.dev>
In-Reply-To: <238013.rc1232894060@nixpkgs.nixlore.dev>
References: <238013@nixpkgs.nixlore.dev> <238013.rc1232894060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238013#discussion_r1237188536
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +168,72 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    This is the same as `lib.path.hasPrefix`.
> +    If this is `false`, the other attributes will throw an error when evaluated.
> +
> +  - `components` (list of strings): The resulting path components after removing the prefix.
> +    If the first path is the same as the second path, this value is `[ ]`.
> +
> +  - `subpath` (string): The result as a normalised subpath string, see `lib.path.subpath.normalise`
> +    This is the same as `lib.path.subpath.join components`.

The problem is that it's not clear what `removePrefix` should return. If it returns a subpath string but you need coomponents, you'd have to parse them (I want to add `subpath.components` for that in the future), but that operation is a bit expensive.

In turn if `removePrefix` were to return components, it would be inconsistent because `append` doesn't take components, but rather a subpath.

To make it obvious and unambiguous what the function returns and have both use cases, we could do `removePrefixAsSubpath` and `removePrefixAsComponents`, but at that point an API as suggested in this PR feels cleaner.

For more context, I would also like a function like this in the future:

```
lib.path.parts :: Path -> {
                    root :: FilesystemRoot;
                    components :: [ Component ];
                    subpath :: Subpath;
                  }
```

Which would have a very similar interface, and where alternatives wouldn't be as great.

Maybe that function should come before this one.
