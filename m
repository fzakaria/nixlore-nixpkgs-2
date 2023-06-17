From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.removePrefix`: init
Date: Sat, 17 Jun 2023 00:27:43 +0000
Message-ID: <238013.rc1232894060@nixpkgs.nixlore.dev>
In-Reply-To: <238013.patch.6626d8cc4de8@nixpkgs.nixlore.dev>
References: <238013@nixpkgs.nixlore.dev> <238013.patch.6626d8cc4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238013#discussion_r1232894060
X-GitHub-Login: fricklerhandwerk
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

This is clever but cumbersome, and not more convenient than 

```nix
if hasPrefix a b
  then subpath.join (removePrefix a b)
  else throw "oopsie"
```

We can still keep the good error messages in case people don't bother to do the check on their own.

If you're worried about consistency with passing around components instead of a subpath string – well, there is the type signature and one can always add a doc comment stating this is more efficient and one can easily bake it back together into a string with `subpath.join`.

An alternative is providing a "convenience" layer such as `removePrefixAsSubpath` (giving the one doing more work a longer name), but this is more to type than the explicit join.
