From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add `lmathx` and `lmpfrlib` Lua packages
Date: Sat, 07 May 2022 17:19:26 +0000
Message-ID: <171975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171975
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds two numerics-related Lua packages:

- [`lmathx`][1] by Luiz Henrique de Figueiredo, which exposes additional mathematics functions from libm;
- [`lmpfrlib`][2] by Hartmut Henkel, which provides a binding to the widely-used [GNU MPFR][3] mulitprecision floating point library.

One thing worthy of mention is that the `lmathx` upstream provides, and the LuaRocks repository describes, three separate and somewhat different tarballs for Lua 5.1 (thus also -JIT), 5.2, and 5.3. While I could extract the differences into patches, I thought it simpler to just select the appropriate definitions by hand depending on the version of luaPackages being evaluated. This results in a fairly unpleasant if-then-else ladder, though.

[1]: https://web.tecgraf.puc-rio.br/~lhf/ftp/lua/#lmathx
[2]: http://www.circuitwizard.de/lmpfrlib/lmpfrlib.html
[3]: https://www.mpfr.org/

###### Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - The interactive shell part is surprisingly useless when adding packages for several Luas at once, unfortunately, because only one can survive due to conflicts; thus for the interactive part I also entered the appropriate `nix shell --expr` incantations manually
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Lua modules, in this case
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171975
base-commit: d4aca509e6820203ce4ef71695d80bfe498393ed
