From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sun, 28 May 2023 17:36:12 +0000
Message-ID: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR introduces a unified approach to implementing build helpers that support fixed-point arguments and bring such support to existing build helpers.

The fixed-point arguments support in `stdenv.mkDerivation` is introduced in #119942, and there are ongoing attempts to make other build helpers support such syntax (`buildRustPackage` refactor #194475,  `buildGoModule` refactor #225051). The overlay style `overrideAttrs` brought by the `stdenv.mkDerivation`  change can be used to implement the functionality, which is adopted by the `buildRustPackage` refactor and the previous version of the `buildGoModule` refactor. The challenge of such an approach is that the whole [set pattern](https://nixos.org/manual/nix/stable/language/constructs.html#functions) matching the input arguments are degenerated into a single identifier, making it hard to see from the source code which attributes to the build helper accepts.

The new Nixpkgs Library function, `lib.extendMkDerivation` accepts a base build helper and an attribute overlay (an overlay in the form `finalAttrs: args: <attrsToUpdate>`), and returns a new build helper by extending the base build helper with the attribute overlay via its `<pkg>.overrideAttrs`.

The following is the definition of an example build helper, `mkLocalDerivation`:
```nix
lib.extendMkDerivation {
  constructDrv = stdenv.mkDerivation;
  extendDrvArgs =
    finalAttrs:
    {
      preferLocalBuild ? true,
      allowSubstitute ? false,
      ...
    }@args:

    # No need of `// args` here.
    # The whole set of input arguments is passed in advance.
    {
      # Attributes to update
      inherit preferLocalBuild allowSubstitute;
    };
}
```
For existing build helpers with arguments that cannot be passed to the base build helper, `lib.extendMkDerivation` provides an attribute `removedAttrNames` to specify arguments not to pass down to the base build helper.
```nix
lib.extendMkDerivation {
  constructDrv = stdenv.mkDerivation;
  extendDrvArgs =
    finalAttrs:
    {
      preferLocalBuild ? true,
      allowSubstitute ? false,
      specialArg ? (_: false),
      ...
    }@args:

    {
      # Arguments to pass
      inherit preferLocalBuild allowSubstitute;
      # Some expressions involving specialArg
      greeting = if specialArg "hi" then "hi" else "hello";
    };

  excludeDrvArgNames = [
    "specialArg"
  ];
}
```
Aside from `removedAttrNames` `lib.extendMkDerivation`, other optional arguments are used to manipulate their behaviors. For example, `lib.adaptMkDerivation { transformDrv = toPythonModule; }` applies the function `toPythonModule` to the derivation produced by the derived build helper.

Cc:
Python maintainers: @FRidh @mweinelt @jonringer
Author of the `buildRustPackage` refactor PR @amesgen
Reviewer of the `buildGoModule` refactor PR @zowoq
Author of the merged recursive `stdenv.mkDerivation` PR @roberth
People who mention 119942 in Python application definition: @LunNova

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234651
base-commit: 93d6bb5a0d5bb854e8af0ef5e5f21fbe02bfcae2
