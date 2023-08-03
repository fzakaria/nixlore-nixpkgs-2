From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Thu, 03 Aug 2023 15:47:55 +0000
Message-ID: <246386.c1664227640@nixpkgs.nixlore.dev>
In-Reply-To: <246386@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#issuecomment-1664227640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One concern I have with this is that we will no longer have something equivalent to `nix run`.

It can't be exactly equivalent to `nix run` because that commands has some extra behavior such as prepending to `PATH`.



> * Have a way to explicitly disable `mainProgram` for packages that do not have a main program, something like `mainProgram = null` which should throw a meaningful error message when used with `lib.getExe` or `nix run`

This could be used for representing "this is not a data incompleteness problem", but I don't know if it makes the user experience that much better. Maybe?

I would recommend against using this format to reinstate the `name`/`pname` default behavior, because doing so does not lead to an improvement in nixpkgs data quality.


> * maybe this can be implemented as a default `passthru.tests` in `stdenv.mkDerivation`

This has some characteristics similar to the pkg-config metadata. [This post](https://discourse.nixos.org/t/adding-pkg-config-metadata-to-nixpkgs-packages/25281) aggregates some links that show how that was discussed and implemented.

I'm not a huge fan of making `mkDerivation` even more complicated, and perhaps this could be a separate "package set" containing the checks.

For sure there's more than one way to go about this.

Pet peeve: it's not `passthru` if it's an automatically added test. I wish we could just call it the `tests` _package attribute_, where `passthru` is just an implementation detail of how you create it with `mkDerivation`.

> * The same check can be added to NixOS options that accept a package, so things fail at build time instead of runtime

Not sure how this would work. `types.package` options have a value that's just the store path without `/bin/anything`.



> treewide setting of `meta.mainProgram`

This is valuable data even if it's a fractional bit of information for many packages.
