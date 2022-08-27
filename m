From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/make-options-doc: tweak CommonMark name escaping for broader compat
Date: Sat, 27 Aug 2022 20:56:52 +0000
Message-ID: <188538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188538
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The current escaping mechanism of option names does not work with some common
markdown libraries like python-markdown: `a.\<b\>.c` is converted to HTML which
is displayed as `a.\**.c` (cf. [babelmark3][1]) instead of the intended `a.**.c`.
This PR makes the escaping more universal.

Alternatively, this could be fixed by replacing `<`/`>`/ by `&lt;`/`&gt;`, but
using proper HTML escaping felt a bit more principled.

[1]: https://babelmark.github.io

###### Testing

Compare the rendered output of `nix-build` of this file:
```nix
{ pkgs ? import ./. { } }:

let
  inherit (pkgs) lib;
  inherit (lib) types;
  testType = {
    options.a = lib.mkOption {
      description = "a";
      type = types.attrsOf (types.submodule {
        options.c = lib.mkEnableOption "c";
      });
    };
  };
  eval = lib.evalModules { modules = [ testType ]; };
  md = (pkgs.nixosOptionsDoc { inherit (eval) options; }).optionsCommonMark;
in
pkgs.runCommand "module.html" { } ''
  ${pkgs.python3Packages.markdown}/bin/markdown_py ${md} -f $out
''
```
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188538
base-commit: 219b71278a6dc5ea8493974b1d184096f3fd4047
