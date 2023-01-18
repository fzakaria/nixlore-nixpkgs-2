From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package sets within derivations (i.e. `python3.pkgs`) are not spliced
Date: Wed, 18 Jan 2023 06:57:03 +0000
Message-ID: <211340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211340
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this while trying to get LLVM to eval under cross-compilation as [part](https://github.com/NixOS/nixpkgs/pull/194634/commits/888f966869d66b85042dc0971d1fc046578bf6f9) of #194634.

Apologies if this has already been addressed elsewhere; I know @Artturin has been working on fixes and cleanup for splicing recently but I didn't see this _specific_ issue brought up in any of the existing issues and PRs.

## Problem

As detailed in https://github.com/NixOS/nixpkgs/pull/194634/commits/888f966869d66b85042dc0971d1fc046578bf6f9, packages that are in package sets within derivations (i.e. the `psutil` package within `python3.pkgs` where `python3` is a derivation) do not get spliced.

This can be observed via `__splicedPackages` (I know this is meant to be an implementation detail but it _is_ the attrset that [top-level `callPackage` draws from](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/top-level/splice.nix#L128-L169) and it's handy for debugging):
```
> np = (import <nixpkgs> { }).pkgsCross.aarch64-multiplatform

> np.__splicedPackages.hello ? __spliced
true

> np.__splicedPackages.python3Packages.psutil ? __spliced
true (!!)

> np.__splicedPackages.python3.pkgs.psutil ? __spliced
false
```
Note that accessing the python package set via `python3Packages` in the above **does** give you spliced packages.

---

This happens because of the way splicing operates on derivations:
https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/top-level/splice.nix#L47-L82

Only the output attributes of a derivation are spliced; all other attributes are passed through as is.

Attrsets, on the other hand, are spliced recursively (on all attributes):
https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/top-level/splice.nix#L83-L98

---

Tying this back to the example above, `python3Packages` (despite being [defined as an alias to `python3.pkgs`](https://github.com/NixOS/nixpkgs/blob/a23d4a7d6f92cca057db14766e703803b2973c76/pkgs/top-level/all-packages.nix#L16361)) **is** spliced because the splice function is passed that attrset when recursively processing the top-level package attrset (whereas when the slice function encounters `python3` it does not recurse into `python3.pkgs` because `python3` is a derivation).

## Potential Solutions

### 1: Have `pkgs` be already-spliced in such places

i.e.: instead of relying on the [top-level splicing](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/top-level/splice.nix#L169) to splice such package sets, have this be the responsibility of the package set's scope.

#### Tangent: Splicing and Scopes

There's already _some_ precedent for this; today scopes that use [`makeScopeWithSplicing`](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/top-level/splice.nix#L150) are automatically given a [`newScope` and a `callPackage`](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/lib/customisation.nix#L292-L293) that contains [spliced versions of the packages in the scope](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/lib/customisation.nix#L282-L290):
https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/lib/customisation.nix#L280-L305

Here's how the python scope is set up, for example:
  - the set of python overlays and the python package sets from the other `pkgsBuildBuild`, `pkgsBuildHost`, etc. sets are given to `makeScopeWithSplicing`; this yields the `pythonPackage` fixed point:
    https://github.com/NixOS/nixpkgs/blob/7f6ecd4237de0369562dd120fb774467d0845819/pkgs/development/interpreters/python/default.nix#L43-L77
  - that's then exported as a passthru on the `python3` derivation as `pkgs`:
    https://github.com/NixOS/nixpkgs/blob/7f6ecd4237de0369562dd120fb774467d0845819/pkgs/development/interpreters/python/default.nix#L97

Crucially, the spliced packages `makeScopeWithSplicing` produces are _not_ made available in the actual scope (i.e. the package set; `python3.pkgs` in the above) itself but _are_ made available to packages within the scope via the `callPackage` machinery.

This actually means that the contents of scopes like `python3Packages` (i.e. scopes that _are_ exposed directly – not via a derivation – and are spliced at the top-level) are actually spliced "twice": once as part of the `makeScopeWithSplicing` call (accessed by members of the scope) and then again at the top-level (accessed by members of the outermost scope, the top-level).

It would be nice if we could reuse the splicing.

Using the outer scope's splicing within the inner scope is easy to do:
  - we can:
    + pass in the path to the scope being constructed + `__splicedPackages` to [this function](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/lib/customisation.nix#L280)
    + and then use `__splicedPackages. ...` in lieu of `spliced0`

But this is problematic in cases where the scope is overriden (i.e. `overrideScope`) _outside_ of an overlay-like context (where the top-level binding of that scope is also updated). In such cases, the scope's `callPackage` will continue using the original pre-`overrideScope` version of the packages within the scope because the splicing would still be pulling things from the top-level `__splicedPackages`. Put another way: `overlays = [(f: p: { python3Packages = p.python3Packages.overrideScope (_: _: { ... }); })]` would be okay because `nixpkgs.python3Packages` is updated to point to the overriden scope but just doing `(nixpkgs.python3Packages.overrideScope (_: _: { ... })).some-package` would not be okay.

Going the other way (using the scope's splicing for the top-level) seems a little trickier but wouldn't have this issue. We'd need to have the `makeScopeWithSplicing` [expose](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/lib/customisation.nix#L291) the spliced attrset with something like a `__splicedPackages` attr and we'd then want [`spliceReal`'s handling of attrset](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/pkgs/top-level/splice.nix#L84) to check for such an attr and use it instead of redoing the splicing itself. I don't _think_ this runs into any recursion issues but I have not tested this yet.

Ultimately this (splicing scopes multiple times) is somewhat orthogonal to this issue but the above has some overlap with the potential solutions below and might influence a decision there.

---

Now that we know how scopes get spliced:

The most straight-forward way to have our scope yield an already-spliced `pkgs` attr is probably to get `makeScopeWithSpliced` to give us it's spliced attrset. We can modify [`makeScopeWithSpliced`](https://github.com/NixOS/nixpkgs/blob/6796675202b8d32e151a31ec71218cff04b2447a/lib/customisation.nix#L280) to expose the attrset as `__splicedPackages = spliced` (as discussed above) and then swap out this line:
https://github.com/NixOS/nixpkgs/blob/7f6ecd4237de0369562dd120fb774467d0845819/pkgs/development/interpreters/python/default.nix#L97

for `pkgs = pythonPackages.__splicedPackages`.

We would also have to replicate this change for all other users of `makeScopeWithSpliced` that export their package set as part of a derivation's attrs.

### 2: Adjust `spliceReal`'s handling of derivations

Recursing on all of the attributes of every derivation seems fraught but maybe it's safe to recurse on `drv.passthru` or an opt-in list of attributes (i.e. we could have `spliceReal` look for a passthru attr named `__spliceRecurseAttrs` on derivations) or maybe even just `pkgs` (since that seems to be the convention used).

This has the benefit of not requiring any changes from users of `makeScopeWithSpliced` and handling splicing for packages that are referenced via a derivation's attrs (depending on how general we adjust `spliceReal` to be on derivation attrs).

### 3: Discourage using package sets like `python3.pkgs` "directly"

(and instead push people to use `python3Packages`, `lua5Packages`, etc. in nixpkgs)

This seems suboptimal, both because this will be [another](https://github.com/NixOS/nixpkgs/issues/204303) thing that'd need to be enforced in nixpkgs to have cross work for packages and because the `foo.pkgs.bar` pattern (where `foo` is a derivation) seems pretty pervasive in nixpkgs (`python`, `lua`, `perl`, `postgresql`, etc.).

---

A version of option 2 (with the `__splicedPackages` attr for deduplicating the work of splicing scopes as a follow-up PR if it doesn't cause breakage) seems like the least-worst fix to me but I'm not particularly satisfied with any of these solutions; hopefully there's a more elegant solution that I'm missing 🤞.

cc: @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211340
