From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] lib.systems.parse: remove now-unnecessary windows hackery
Date: Wed, 16 Aug 2023 04:13:12 +0000
Message-ID: <249090.rc1295359663@nixpkgs.nixlore.dev>
In-Reply-To: <249090.rc1293393464@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev> <249090.rc1293393464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090#discussion_r1295359663
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -496,7 +496,15 @@ rec {
> [...]
> +    # gnu-config considers "mingw32" and "cygwin" to be kernels.
> +    # This is obviously bogus, which is why nixpkgs has historically
> +    # parsed them differently.  However for regression testing
> +    # reasons (see lib/tests/triples.nix) we need to replicate this
> +    # quirk when unparsing in order to round-trip correctly.
> +    if      abi == abis.cygnus        then "${cpu.name}-${vendor.name}-cygwin"
> +    else if kernel == kernels.windows then "${cpu.name}-${vendor.name}-mingw32"
> +    else "${cpu.name}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";

> I think this _should_ be possible to eliminate.

It's not.  Your patch to GNU config made `msvc` and `gnu` valid windows ABIs, but did not make `cygnus` a valid ABI.  So we either have to keep doing the parse-time translation or else make a breaking change to anybody out-of-tree who's referencing `lib.systems.abis.cygnus`.  I don't have any problem with a deprecation+migration for `abis.cygnus`, but that doesn't belong in this PR (a rebase of #235230 "add the test suite and make it pass").

> You changed the normal form so the config we used in in `examples.nix` 

> Does your testing current use `examples.nix`?

No.  This PR has nothing to do with `examples.nix`.

The test suite tests the parser (`lib.systems.parser.mkSystemFromSkeleton`).  The parser is used by lots of things.  Most things that use `examples.nix` (like `pkgsCross`) also use the parser; that's the only connection between the two.
