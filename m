From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.removePrefix`: init
Date: Thu, 22 Jun 2023 09:45:02 +0000
Message-ID: <238013.rc1238279466@nixpkgs.nixlore.dev>
In-Reply-To: <238013.rc1232894060@nixpkgs.nixlore.dev>
References: <238013@nixpkgs.nixlore.dev> <238013.rc1232894060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238013#discussion_r1238279466
X-GitHub-Login: roberth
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

> The problem is that it's not clear what `removePrefix` should return.

I think I'd expect a subpath because these functions have string counterparts.

I agree with @fricklerhandwerk that it's ok to have more functions.

> potential cost of performance

I was going to say that `__toString` is cheaper than `outPath`, but I guess we're dealing with a list :clown_face: 
Just an `Attr` of 24 bytes added to an existing contiguous array and no extra thunk if `__toString` doesn't have the value in its scope, but rather uses the argument. iirc.
