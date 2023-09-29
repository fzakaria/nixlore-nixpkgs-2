From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 29 Sep 2023 17:06:22 +0000
Message-ID: <231951.c1741230371@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1741230371
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs @alyssais After discussing with @Ericson2314, I think I will go back to an intermediate solution where I will build a `uefiPkgs` package set and will work with gnu-config to figure out the right triples to use in the future.

I don't see how the current approach could succeed without reinventing the stdenv stages booter or hacking inside the Rust derivation significantly, for multiple reasons I see:

- the lanzaboote stub is a UEFI package, it requires host platform = UEFI as code, but is built in lanzaboote tool as data.
- to build it as data, we need to have a UEFI stdenv where build != host = target = UEFI, otherwise nixpkgs will err on unsupported system. We can cheat out our way from this and decide to add many fake systems to say that in fact it can compile on any platform as data rather than code, which seems to me, a bit sad and go against the spiritual idea of our cross compilation infrastructure.
- to build it as data, we not only need build != host = target = UEFI, we need a cross-compiler, that is, a rustc with build = host != target (= UEFI), as we usually don't build our rustc for all targets, we can use the recent fast cross compile feature to reuse build = host layer and just extend it with the target stdlib. The problem is that the CC/CXX for the target is chosen like this:

```nix
    ccForBuild  = ccPrefixForStdenv pkgsBuildBuild.targetPackages.stdenv;
    cxxForBuild  = cxxPrefixForStdenv pkgsBuildBuild.targetPackages.stdenv;
    ccForHost  = ccPrefixForStdenv pkgsBuildHost.targetPackages.stdenv;
    cxxForHost  = cxxPrefixForStdenv pkgsBuildHost.targetPackages.stdenv;
    ccForTarget  = ccPrefixForStdenv pkgsBuildTarget.targetPackages.stdenv;
    cxxForTarget  = cxxPrefixForStdenv pkgsBuildTarget.targetPackages.stdenv;
```

where `pkgs[A][B]` is injected via `callPackage`. The issue is `lanzaboote-stub` is injected via the host stdenv `callPackage`, so those `pkgs[A][B]` are usually wrong because they refer to a non-cross-compiling environment.

A way to solve this is probably to ditch the callPackage injection for `lanzaboote-stub` and create a new scope for lanzaboote UEFI packages, use the `callPackage` induced by this to recreate a Rust platform tailored for that usecase.

But in the end, it feels like this is just reinventing `uefiPkgs` locally.

So I would like to just create a new scope `uefiPkgs`, push lanzaboote-stub there, and let `pkgs.uefiPkgs` automatically setup cross compilation for UEFI. In the case, where we would already load cross compilation to let's say UEFI, uefiPkgs would be identity, if we cross compile to aarch64, uefiPkgs would attempt to be the composition of cross compiled.

In this instance, we don't need to reimport nixpkgs I believe, we can have `top-level/uefi-packages.nix` if we want and list very few packages.

What do you think about this?
