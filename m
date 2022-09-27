From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby: Make version overridable
Date: Tue, 27 Sep 2022 12:57:31 +0000
Message-ID: <193174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193174
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Previously, because the `version` attrset passed to `generic` was not overridable, trying to use this to change the Ruby version to, e.g., a different point release like so:
```
final: prev: {
  ruby_3_1_1 = prev.ruby_3_1.overrideAttrs (old: {
    version = "3.1.1";
    src = fetchurl { ... };
  });
}
```
would result in some unexpected behavior as the original version would still be used. For example, the shared library built would be for the *original* version, not the overridden one, and so have a confusing name like `libruby-3.1.2.so.3.1.1`.

This moves the args to `generic` into the `makeOverridable` function, allowing something like this:
```
final: prev: {
  ruby_3_1_1 = ruby_3_1.override {
    version = let
      rubyVersion = import ../development/interpreters/ruby/ruby-version.nix { inherit lib; };
    in rubyVersion "3" "1" "1" "";
    sha256 = "...";
    patchsetsVersion = ruby_3_1.passthru.version; # or = null
  };
}
```
As `patchsets.nix` in nixpkgs uses specific versions, optionally allow using patchsets from a different version than `versions` to, e.g., use those of a similar release. Or just specify `null` to ignore them.

This is helpful for some downstream consumers as they may get a specific version they need without needing to patch nixpkgs, pin old nixpkgs, or maintain out-of-tree copies of the derivations. As nixpkgs is not explicitly supporting different versions, the burden is still largely on downstream. Meanwhile, it may help encourage adoption by providing more flexibility to downstreams that need it.

###### Things done

I did not build downstream dependencies, however it’s not really necessary since the derivations themselves are unchanged here (a good sign). I.e., I rebased this change onto nixos-unstable and ran `nix build '.#'ruby_{2_7,3_0,3_1} -j0` successfully.

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193174
base-commit: 7e52b35fe98481a279d89f9c145f8076d049d2b9
