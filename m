From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 13 Jan 2024 07:53:39 +0000
Message-ID: <234651.rc1451378897@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1443689141@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1443689141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1451378897
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> [...]
> +    ;
> +})
> +```
> +:::
> +
> +Should there be a need to modify the result derivation, `lib.customisation.extendMkDerivationModified` additionally takes a derivation modification function as the first argument. See the definition of `buildPythonModule`/`buildPythonApplication` in `pkgs/development/interpreters/python/mk-python-derivation.nix` for practical use cases.
> +
> +Extending a build helper with `lib.extendMkDerivation` is different from extending the fixed-point arguments with `lib.extend` or [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs), as the implementation can choose *not* to pass some input arguments (e.g. `impassablePredicate`) down the base build helper instead of having to pass everything like a conventional [override](#chap-overrides).

I'm trying to express that:
1. `finalAttrs` is not the fixed point of the "unfixed arguments" (`finalAttrs: { ... }`) taken by the resulting build helper, but the plain arguments to pass to the underlying `mkDerivation`.
2. Unlike an overlay, the "implementation" (`impl`) could choose *not* to pass certain attributes.

The following image contains some data diagrams. The two diagrams in the bottom half of the image represent the data flow for "package overlays passing to nested `<pkg>.overrideAttrs`" and "implementations passing to nested `lib.extendMkDerivation`. Sorry for the ugly handwriting.

![IMG_20240113_153839_858.jpg](https://github.com/NixOS/nixpkgs/assets/44064051/81b05313-e00d-4fe4-8fbc-808c23c94244)
