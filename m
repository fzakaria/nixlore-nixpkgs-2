From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.removePrefix`: init
Date: Thu, 22 Jun 2023 07:24:03 +0000
Message-ID: <238013.rc1238111963@nixpkgs.nixlore.dev>
In-Reply-To: <238013.rc1232894060@nixpkgs.nixlore.dev>
References: <238013@nixpkgs.nixlore.dev> <238013.rc1232894060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238013#discussion_r1238111963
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

>     lib.path.parts :: Path -> {
>                     root :: FilesystemRoot;
>                     components :: [ Component ];
>                     subpath :: Subpath;
>                   }

This is what's currently called `deconstructPath` somewhere internally, right?

There could be two sets of APIs, one for component-wise paths and one for strings. We also originally discussed a structured representation that is string-coercible, but you deemed that too expensive performance-wise.

I'm personally inclined to keep the interface *and* implementation simple even at the potential cost of performance at scale. We have nice primitives that would make additions almost trivial, and I think we should use them. If that indeed becomes a real performance problem, one can still go measure and figure out alternatives. For now I'd prefer handling strings as we started out with. It's also more predictable for the user, as at each step you'd get out what you expect a path to look like. Otherwise we're opening up the can of design worms all over again.
