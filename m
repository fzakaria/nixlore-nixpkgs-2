From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `overrideAttrs` in an overlay duplicates build flags
Date: Thu, 09 Sep 2021 08:40:03 +0000
Message-ID: <136903.c915883835@nixpkgs.nixlore.dev>
In-Reply-To: <136903@nixpkgs.nixlore.dev>
References: <136903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136903#issuecomment-915883835
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it seems like this behavior was introduced by #134463.

Does it work correctly when avoiding `callPackage`? Knowing this for sure reduces the space where the bug may be.

Having both `override` and `overrideAttrs` is quite unnecessary if arguments are specified as a non-public, non-derivation attribute in `mkDerivation`. Right now that doesn't make sense because the packager's logic can access such an attribute, but with https://github.com/NixOS/nixpkgs/pull/119942, it'd work. Packages would look quite different, but we'd get rid of an unnecessary layer of overriding.

**Multiple layers of overriding are _always_ a source of trouble.** (Something that isn't obvious but very real, e.g. this layered overriding bug, #136267 which was a lucky coincidence that I fixed it, having contributed the broken feature years ago by following bad advice from an inline comment _and_ passing multiple reviews, specifically from the original author of the module system and someone who's intimately familiar with the Nixpkgs core stuff because of his extensive work to rewrite cross-compilation support into what we know today. This proves something about review or about layered overriding. Either way it's reason to be skeptical about layered overriding.)

```nix
pkgs:

pkgs.stdenv.mkDerivation(self@{inputs, ...}: {
  inputs = {
    inherit (pkgs) hello; # these used to be function arguments
  };
  nativeBuildInputs = [ inputs.hello ];
  # ...
})
```

`pkg.override`:
```nix
pkg.overrideAttrs(a: a // { inputs = a.inputs // { hello = pkgs.hello2; }; })
```

We could then have a function for this or just add it to `mkDerivation`, which easily supports this via `self.overrideAttrs`.

The only thing I'm not 100% sure about is cross compilation splicing support in this new setup. Should be a matter of making sure `pkgs` is a `splicedPackages`? @Ericson2314
