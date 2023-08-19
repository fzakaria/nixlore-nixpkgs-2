From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: switch to buildEnv/withPackages
Date: Sat, 19 Aug 2023 20:23:16 +0000
Message-ID: <250243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250243
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to track various changes to modernize `texlive` and make it work like haskell, lua, perl, python, which seem to have converged on the same interface. This comes after quite a lot of work to make the existing `texlive` almost 100% functional and with lots of tests, so we should be able to spot breakages easily. That's the theory anyway.

Feedback and comments are *very* welcome. Cc @veprbl @apfelkuchen6.

### Intended outcome
Building a new TeX Live environment:
```nix
texlive.withPackages (ps: with ps; [ scheme-small dvipng ])
```
Building a TeX Live environment with documentation or a different paper size:
```nix
# replace arguments of buildEnv
texlive.buildEnv.override { packages = ps: with ps; [ scheme-small ]; extraOutputsToInstall = [ "texdoc" ]; }
# extend arguments of buildEnv (e.g. add packages)
texlive.scheme-small.buildEnv { extraOutputsToInstall = [ "texdoc" ]; paperSize = "letter"; }
```
Building a TeX Live package outside of `texlive`
```nix
stdenv.mkDerivation { outputs = [ "out" "tex" ]; ... }
```
Replace a TeX Live package with a different version, or pass other overrides
```nix
texlive.scheme-small.override { packageOverrides = final: prev: { asymptote = asymptote; }; }
```

The changes will also make it easier to ship different snapshots of TeX Live, or at least to upgrade/downgrade locally, and to package [tlcontrib](https://contrib.texlive.info/). We should also become able to deduplicate the formats.

### Roadmap
Here is a tentative roadmap. I believe we have enough of the difficult parts in draft form to make it by 23.11, and be prepared to drop the old stuff in 24.05/24.11, so that we make a single big change. We should really try to do this once: I already made a mistake this cycle when introducing `tlDeps`, which in hindsight was the wrong choice (see `requiredTeXPackages` below)!

Still, each step should be fully backward compatible, so we *can* stop halfway if we don't make it.

#### Internals (no rebuild, fully backward compatible, new interface undocumented and prefixed with `_`)
0. [x] Procure more tests! #248960 for start, plus #247798 to fix `tests.texlive.licenses`.
1. [X] Refactor the packages ~~outside of `texlive` (fix #237227)~~. Edit: new scope postponed as it takes more thinking than I expected.
   - [x] Refactor package building in separate `buildTeXLivePackage` (ready in #247550). Strictly for *TeX Live* packages so tightly coupled with `tlpdb.nix`, not for general use.
2. [x] Use a 'multi-output' approach for TeX Live packages. Proof-of-concept in #249803: not literally multi-output, packages are still groups of fixed output derivations that build independently of each other.
   - [x] Rewrite `buildTeXLivePackage` accordingly (ready in #250963).
   - [x] ~~Backward compatibility: provide 'alias' `texlivePackages.example.pkgs` with old `tlType` interface, set `texlive.example = { inherit (texlivePackages.example) pkgs; }`.~~ Edit: maybe there won't be a `texlivePackages`.
3. [x] Implement `texlive._buildEnv` and shorthand `texlive._withPackages`.
   - [x] Rewrite `combine` logic for multi-output packages (mostly ready in #250805; proof-of-concept with more improvements in #249803). Suggested arguments: `{ extraName, extraOutputsToInstall, extraVersion, packageOverrides, packages, paperSize }`. For instance `extraOutputsToInstall = [ "texdoc" ]` adds the package docs; `packages = [ example example.texdoc ]` adds the docs for `example` only. (`paperSize` implemented in #248768).
   - [x] Change `tlDeps = [ ... ]` dependencies into `requiredTeXPackages = ps: [ ... ]`. Otherwise the packages may be pulled from the wrong scope.
   - [x] Backward compatibility: keep accepting `tlDeps` for dependencies and `pkgFilter` for adding or removing packages (ready in #250805).
   - [x] Make `combine` a thin layer over `buildEnv` (ready in #250805).

#### Switch on new interface
4. [x] Enable `.withPackages`.
   - [x] Switch Nixpkgs to `.withPackages` #265514.
   - [x] Document `.withPackages` (#265658).
   - [x] Stabilize `.overrideTeXConfig` and document it.
   - [x] Add comments to Release Notes.
   - [x] Document new way of building TeX Live packages (as 'multi-output' packages) and deprecate old `tlType`, `tlDeps`, `pkgs`.
   - [x] Expose TeX Live packages in search? Which also means being honest about how many packages are rebuilt during upgrades.

#### Next release cycle? 
5. [ ] Make the TeX Live packages overrideable.
   - [ ] Decide a stable interface for `buildTeXLivePackage`, decoupled from the quirks of `tlpdb.nix` as much as possible.
   - [ ] Expose `overrideTeXLiveAttrs`.
6. [ ] Create a properly spliced scope for `texlive`; it must be possible to override binaries and packages simultaneously in a consistent way, and supporting cross compiling as far as possible (`buildEnv` cannot be cross compiled, unfortunately). Discussion in progress at #250416 and #250626.
7. [ ] Deprecate `.combine`.

By deprecation, I mean add a deprecation notice with `lib.warn` and use `config.allowedAliases` to prevent usage within Nixpkgs.

Ideal scenario, we merge everything by the end of September, to have a good period of testing before 23.11.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250243
