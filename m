From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Sat, 02 Dec 2023 03:27:42 +0000
Message-ID: <116275.c1837023092@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275#issuecomment-1837023092
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fare Could you explain the POP-native approaches to the following Nixpkgs extension patterns?

First, many objects in Nixpkgs exhibit multiple "axes" of extensibility. Your standard package derivation object `pkgs.hello` (from effective proto `finalPkgs: prevPkgs: prevPkgs // { hello = finalPkgs.callPackage ../by-name/he/hello/package.nix { }; }`) exhibits, through an internal call to `lib.customisation.makeOverridable`:

1. extensibility on the overriding attrset argument to `callPackage` (`.override` (internally, `overrideArgs`)
    + provides a light alternative to instantiating an inherited package set with a "shallow" overlay per package
2. extensibility on the argument to `stdenv.mkDerivation` (`.overrideAttrs`) (if the attribute `.overrideAttrs` is present on the base result)
3. extensibility on the derivation arguments (`.overrideDerivation`), accounting for splicing.

The effective "shallow" overlay in `overrideArgs` only effects direct references to the package set in the function args, leaving both transitive package set references & references through machinery like `callPackage` or the `pkgs` instance that are passed in through the overridden arguments alone. The `overrideAttrs` and `overrideDerivation` extensibilities utilize `makeOverridable`'s internal helper `overrideResult`, as they both rely on evaluation of the base object after function arguments are overridden.

I would figure that ideally, all this extensibility can & should be (able to be) handled in the same inheritance DAG, to avoid overly constraining the order of prototype composition. If a package function within a package set acts like a normal proto for the package set, then `overrideResult` is no longer necessary for the `overrideAttrs` and `overrideDerivation` extensibilities, but, if extensibilities at the package level, along with the package set level, are implemented via POP, the problem of multiple interfaces being targeted for extensibility still remain.

Additionally, you can have functions that wrap `stdenv.mkDerivation`, like `mkPythonDerivation`, that are inextensible by default (the case for `mkPythonDerivation`) unless they override `.overrideAttrs` on the result of the function they're overriding, probably via similar machinery to `stdenv.mkDerivation`'s `makeDerivationExtensible`, making `stdenv.mkDerivation`'s arguments inaccessible for further extension in the process. Ideally, allowing extension of one wouldn't disallow extension of the other.

My guess is that with POPs, `mkPythonDerivation` would be implemented via a proto that has the proto for `stdenv.mkDerivation` in its supers. Similarly, `stdenv.mkDerivation` would have a base derivation POP with native derivation arguments in its "interface", but when overriding at that level you'd want to ensure that you're before `stdenv.mkDerivation`'s proto. AFAIK, you can only specify protos that need to come before you in the proto precedence list, and not protos that need to come after you in the proto precedence list. For comparison, consider that systemd units can specify both `Before=` and `After=` options.

Also, if I want to write a robust transformer function for package POPs that can be relied upon to transform the package object before the transformations of `stdenv.mkDerivation` but after any interface-affecting transformations, such as those by `mkPythonDerivation` (e.g. consider that `mkPythonDerivation` defaults `.doInstallCheck` to `true` and my transformations here want to act on that computed data, not see the raw undefaulted value of `.doInstallCheck`), i.e. can be relied upon to be sorted after interface-affecting protos but before `stdenv.mkDerivation`'s protos in computed inheritance lists, how would I go about that?

Second, how would POPs handle the sort of detached extensibility present in objects like `pythonInterpreters` / `python3 = pythonInterpreters.python3;` / `python3Packages = python3.pkgs;`? The shared `python-packages-base.nix` Python package set "belongs" to `pythonInterpreters`, and it would make sense to allow applying extensions to all Python package set instantiations through that object, but extension of the instantiated Python package set needs to occur at `python3` and/or `python3Packages`. Even if `pythonInterpreters` exposed no Python interpreter attributes that instantiate Python package sets, the uninstantiated shared Python packages set should be extensible via protos. (I've accomplished this pattern with the `lib.customisation` package scope machinery before.)

Also, while fiddling with my own mini POP implementation, I realized that `lib/pop.nix` currently stores & works with `__meta__.extension`. Why is an extension stored over the actual proto (`__meta__.proto`)? I don't know of anything that currently hard relies on `__meta__.extension`, and `__meta__.proto` better reflects what POPs actually care about.
