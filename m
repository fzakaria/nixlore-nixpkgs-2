From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorg Nixpkgs --- rip off bandaid approach
Date: Sun, 08 May 2022 14:13:47 +0000
Message-ID: <172008.c1120426477@nixpkgs.nixlore.dev>
In-Reply-To: <172008@nixpkgs.nixlore.dev>
References: <172008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172008#issuecomment-1120426477
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have more questions than answers. Here we go :)

> If you want something different, you need to rebuild the fixed point manually.

We'll want to help with this in some way. Also there's real information in the glue, that we can't ignore.

 - package arguments have generic names, because otherwise the user can't know where to inject their version of things
 - packages need to specify versions and variants of their dependencies somehow

The current pattern is to write an abstract package function somewhere in `pkgs/`, then `callPackage` it with the right dependency versions/variants in `pkgs/top-level/all-packages.nix`.

I suppose this information can be made first class as a function from something _like `pkgs`_ to the package function arguments?

How will packaging functions like `runCommand` and `buildGoModule` be replaced?

> rip off bandaid [...] Any idea how we get there incrementally?

This seems like a good idea because incremental changes would be too numerous and disorganized. For this change to be viable, we need a plan. I'd suggest experimenting in a fork, _adding_ to Nixpkgs only, so that it can be merged without breaking continuity for users and maintainers. Packages can migrate individually. The two solutions should coexist in the same monorepo to make the migration feasible; incrementality not by making small changes, but by interoperability during the migration. The risk is that the migration gets stuck because the new solution isn't good enough, so that's why we need to validate the new solution in a fork first.

> derivations shouldn't leak either inputs, but just return string (single output) or record of strings. Anything we want to expose should be done with `passthru`

The new `mkDerivation` equivalent must accept only declared arguments like `name` and `env : attrsOf stringLike`.

If it doesn't have overriding, we don't need `passthru`. `//` on the result will do.

```
nix-repl> builtins.length (builtins.attrNames hello)
42
```

I kid you not.

```
nix-repl> hello.exe
error: attribute 'exe' missing
```

:sob:

--------

Some tangential(?) questions

 - can we split `stdenv` into parts? There's the basics like `mkDerivation` and `setup.sh` and the hooks, and then there's toolchain packages, which we want to be able to override. `stdenvNoCC` is an abomination. I think we should have `setupenv` and toolchain in the `buildInputs` etc. "Standard" is an illusion, just like the FHS.
 - can we split the `mkDerivation` logic into composable parts? There's a lot of logic that gets added by the language infrastructures. If the `mkDerivation` logic was composed, those language infrastructures can integrate a lot better. #119942 allows defining such logic, but is restricted to "prototype inheritance" rather than something more composable like the module system.
