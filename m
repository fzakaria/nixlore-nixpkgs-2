From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 06:04:13 +0000
Message-ID: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation

The current `meta.availableOn` has two problems:

- It is "shallow" -- a package is "available on" a platform even if its `buildInputs` are not
- It only knows about the `hostPlatform`.  For example, a package is "available" even when:
  - the compiler being used cannot emit code for the `hostPlatform`
  - the compiler being used cannot be built for the `buildPlatform`
  - the package's build process assumes it can execute `hostPlatform` binaries but `!buildPlatform.canExecute hostPlatform`

This PR fixes both problems.

##### Specific examples of multi-platform constraints
- Some packages cannot build unless `buildPlatform.canExecute hostPlatform`, and we have no clean way to express this.  Often (`xdg-open`, `p11-kit`, and others) these packages are *optional* dependencies, and the depending package needs to detect their unavailability so they can be omitted rather than simply failing the build.
- LLVM can't be used if `targetPlatform.isMips64n32`, but GCC can
- `go` is missing bootstrap binaries for a few platforms yet can generate code for those platforms, so we can cross-compile to these platforms but can't build a native compiler for them.
- `ghc` is missing usable bootstrap binaries for `powerpc64*`, although it can emit code for (and even compile itself for) that platform.
#### Description of changes

This commit adds `meta.availability.{build,host,target}.{bad,only}`, which are computed automatically, and updates `meta.availableOn` to use these attributes.

- For the hostPlatform this is done in a backwards-compatible way:    `meta.availability.host` incorporates    `meta.{platforms,badPlatforms}` from the package as well as `meta.availability.host.{bad,only}` from its `buildInputs`.  Because the constraints are cumulative at each package, deep recursion (like checkMetaRecursively) is not needed; each package's `meta.availability` only looks at that package's immediate inputs.

- For the buildPlatform and targetPlatform two additional package-provided `meta` attributes are needed: `meta.badBuildPlatforms` and `meta.badTargetPlatforms`.  The latter is needed only for compiler-like packages.
  - I'm not sure `badBuildPlatforms` is useful; I don't have an example for it yet.  However `meta.availability.build.bad` is definitely useful when we have a compiler written in its own language that can generate code for a platform but upstream doesn't provide "bootstrap binaries" for that platform.  Two real-life examples: GHC on powerpc64le and golang on all flavors of MIPS.

This PR also adds a boolean, `meta.requiresBuildCanExecuteHost`, to signal a very common cross-compilation problem: build processes that assume the build platform can execute host platform binaries.

This PR also adds `stdenv.isAvailable pkg` which checks availability constraints for all three platforms (build, host, and target) as well as `meta.requiresBuildCanExecuteHost -> buildPlatform.canExecute hostPlatform`.  This should be preferred over `meta.availableOn platform pkg`.

#### Concrete example

One use-case for this is being able to automatically compile all eligible packages using the `mips64n32` ABI (which cuts memory usage dramatically for pointer-intensive data structures) and build on `mips64n64` only those few packages which don't support `n32` (usually because they're written in Rust or use [`boost-context`](https://github.com/NixOS/nixpkgs/pull/245300)).

The clumsy way of working around this would be to [have `buildRustPackage`    inject `meta.badPlatforms` values into the packages it creates](https://github.com/NixOS/nixpkgs/pull/245304), but    that covers only Rust (not other LLVM-based compilers) and even then covers only    those which use `buildRustPackage`.  Really, it's the wrong layer at    which to express these things.

`meta.broken` isn't helpful here either.  It is shallow, and its "deep" version `meta.available` is based on `throw`, so it can't be used to do anything other than to abort eval (see example below).  This is why `meta.availableOn` doesn't (and can't ever) understand `meta.broken`.

###### Includes

- https://github.com/NixOS/nixpkgs/pull/246644

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245322
base-commit: 2796baace813af0f158cfab41ddbefb64b4efd06
