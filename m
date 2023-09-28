From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] RFC: lib.trivial.withAttrRemainder: Ergonomic pattern matching on attribute sets
Date: Thu, 28 Sep 2023 05:02:11 +0000
Message-ID: <257763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257763
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

RFC for what I think is a new function that I hope will remove the proliferation of `{ a, ... }@args` followed by `builtins.removeAttrs args ["a"]`.

Preamble:
  * If this already exists, please let me know and close.
  * I don't like this name. Please suggest better ones.
  * I don't like the location. Please advise.
  * I hope that `withAttrRemainder` is only used once, to pick an opinionated name for the extra attribute, similar to how `makeExtensibleWithCustomName` is used.
```
Ergonomic pattern matching on attribute sets.

withAttrRemainder :: String -> (attrs -> a) -> (attrs -> a)

Given `withAttrRemainder name f attrs`, `f` is a function taking
an attribute set, and `name` is an arbitrary choice of a new
attribute that will be passed to `f`, along with `attrs`. The
new attribute will contain all the attributes that were *not*
named in f's argument attributes.

This is similar to using `{ a, b, ... }@args` in your function,
where `args` binds to the entire input. The difference is that
in this expression

withAttrRemainder "_more" ({ a, b, _more, ... }@args: <body>)

`_more` is like `args` but with `a` and `b` removed, since your
function already binds them.

This is handy when you would have needed to use
`builtins.removeAttrs` to get rid of `a` and `b` manually.

If `f` does not actually accept an attribute named `name`, it
will not be provided. This allows `f` to be any arbitrary
function over attributes.

Example:
  withAttrRemainder "_theRest" ({ a, _theRest, ... }: _theRest) { a = 1; b = 2; }
  => { b = 2; }
  withAttrRemainder "_theRest" ({ a }: 2) { a = 1; }
  => 2
```
@infinisil @roberth @Ericson2314

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/257763
base-commit: c7e822d38f9ab82f44ba2370111959cbb3644e0a
