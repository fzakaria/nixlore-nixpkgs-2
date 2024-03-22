From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 22 Mar 2024 22:47:05 +0000
Message-ID: <234651.c2016045387@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2016045387
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm concerned about the increasing complexity, while the goal can be achieved through simplification instead: removing the python-specific level of overriding and turning it into an "overlay" on the `mkDerivation` arguments instead.
>
> The alternative strategy is to
>
> 1. Provide this python layer, which contains the relevant `mkPyton*` logic in a way that works with overlay-style overriding. This can be done by reading the existing code, attribute for attribute, and adding the logic to the python layer.
>
> 2. Change the python packages to use that layer in combination with `mkDerivation`, instead of the current `mkPython*` functions.
>
> 3. Perhaps make the `mkPython` functions reuse the overlay so that they don't literally reimplement the same logic. I don't know if this would be worthwhile.
>
> 4. Eventually deprecate the `mkPython*` functions.
>
>
> I have played around with step 1 of the alternative strategy. It is feasible, but it requires a bit of migration for each package. I'm not a nixpkgs-python maintainer, so I don't feel like I should be the one to make the decision whether to accept the complexity of this PR, or refactor to actually _simplify_ the python logic by fitting it into a `mkDerivation` layer.

The proposed `lib.extendMkDerivation` now exposes the attribute overlay used to implement the build helper as `<build helper>.attrOverlay`.

Current `buildPython` implementation contains quite a few arguments that is not/cannot pass down to `stdenv.mkDerivation`, which is why we need `overridePythonAttrs`.

The migration will start by wrapping the implementation inside `mk-python-derivation.nix` with `lib.adaptMkDerivation`, which should cause no rebuilds.

After that, we could start passing down some of those arguments, and pass others through `passthru`. Other attribute specification can access those arguments passed under `passthru` as `finalAttrs.passthru.<arg>`. `overridePythonAttrs` should also be deprecated afterward. All the attribute overriding should go through `overrideAttrs`.

After the grace period of deprecation, we can use `lib.extendMkDerivation` instead of `lib.adaptMkDerivation`. This way, we'll have `buildPythonPackage.attrsOverlay` aside from `buildPythonPackage`.
