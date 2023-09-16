From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mkDerivation buildInputs and other depency attributes
Date: Sat, 16 Sep 2023 23:14:34 +0000
Message-ID: <255190.c1722337844@nixpkgs.nixlore.dev>
In-Reply-To: <255190@nixpkgs.nixlore.dev>
References: <255190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255190#issuecomment-1722337844
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Although the existence of a “target platform” is arguably a historical mistake, it is a common one: examples of tools that suffer from it are GCC, Binutils, GHC and Autoconf. Nixpkgs tries to avoid sharing in the mistake where possible. Still, because the concept of a target platform is so ingrained, it is best to support it as is.

So, it looks like nix replicated the exact same "mistake" it was trying to avoid.

From what I can gather in this [thread](https://discourse.nixos.org/t/cant-wrap-my-head-around-derivation-dependencies/840/7), [GCC itself](https://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html) which is the formatted better in [stack overflow](https://stackoverflow.com/a/66178247) and [represented very well in wikipedia](https://en.wikipedia.org/wiki/Cross_compiler#Canadian_Cross)

![](https://upload.wikimedia.org/wikipedia/commons/c/cb/Example_of_Canadian_Cross%2C_scheme.svg)

In GCC:

- build platform: where GCC (the compiler) was built
- host platform: where gcc will run
- target platform: where the output of gcc will run

Somehow nix took that concept and warped in an attempt to "correct a mistake" but somehow managed to make things even less understandable. From the [manual itself](https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters)

 - buildPlatform: platform on which a package is built
 - hostPlatform: platform on which a package will be run
 - targetPlatform: ???

Put in a table:

| **platform type** | **GCC**                                     | **nix**                    |
|-------------------|---------------------------------------------|----------------------------|
| build             | where compiler was built                    | where package is built     |
| host              | where compiler runs to build an application | where the package will run |
| target            | where the application will run              | ???                        |

-----------------

I'd suggest that if `nix` wants to "not repeat past mistakes", that it should really come up with better terms. I would **not** give old terms a new meaning, yet refer to the old meaning in the new definition.

# Further issues

## depsBuildBuild, depsTargetTarget, depsBuildTarget

This naming build upon the scheme of `dep<host><target>` is extremely confusing. `<host>` can be "build" and `<target>` can be "build". It's completely unclear now if that refers to the `nix` definition of platform or the GCC definition of platform.

## ["Theory of dependency categorization"](https://nixos.org/manual/nixpkgs/stable/#ssec-cross-dependency-categorization)

It starts with

> This is a rather philosophical description that isn’t very Nixpkgs-specific.

IMO, this has no place in a manual. I wouldn't consult Bosch's handsaw manual to read about the theory of blades required to cut certain materials, their required angular momentum, blade material composition and physical characteristics, tooth shape and naming, philosophical musings about the craft of material science, yadayadayada.

---------

It seems to me like the core problem of the dependencies section is the mixing of cross-compilation into bog-standard single-platform compilation. I'd argue, that the average package creator only cares about 2 things, namely which packages do I need to

1. build my package
2. run my package

Therefore, I'd suggest as a first step using `buildDeps` and `runtimeDeps`, or even `devDeps`, `runtimeDeps`, and creating a `crossCompilation` option that takes an attrset with aaaall the complex options present today.

I know I left out "propagated inputs". Do those apply to non-cross compilations? Haven't grokked that yet.
