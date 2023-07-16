From: "jamespwilliams" <jamespwilliams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perlPackages.PerlLanguageServer: init at 2.5.0
Date: Sun, 16 Jul 2023 13:38:05 +0000
Message-ID: <243804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243804
X-GitHub-Login: jamespwilliams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds `Perl::LanguageServer`, a Perl LSP, to fix https://github.com/NixOS/nixpkgs/issues/243306.

Also adds `perlPackages.ClassRefresh`, one of its dependencies, at 0.07.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

##### Notes

`Perl::LanguageServer` does not package any executables (and therefore the built perl package does not contain anything in `$out/bin`). This is because the language server is meant to be executed using a command like `perl -MPerl::LanguageServer -e 'Perl::LanguageServer::run'`

That's a bit annoying. People will install this Nix package into their environment/profile, and then their editor will try to run the `perl` command mentioned above, but it won't work, because their shell will not have the correct `PERL5LIB` entry to include the package.

In order to test, I've run neovim in a nix-shell session. In particular, I've run:
```bash
nix-shell -E 'with import (builtins.filterSource (p: t: baseNameOf p != ".git") /home/jpw/nixpkgs) {}; mkShell { buildInputs = [ perl perlPackages.PerlLanguageServer ]; }'
```
before starting `nvim`. This way, the correct PERL5LIB ends up getting passed when neovim runs its command to start the language server.

Having to launch neovim in a nix-shell is a bit inconvenient though. Workarounds might be:

* making a change upstream to get them to package a script to start the language server (that way, a script with a correct wrapper to set PERL5LIB will be available for users of the built Nix package to call)
* changing neovim to start the language server in a nix-shell session (quite fiddly)

Maybe there's a better fix that I'm missing!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243804
base-commit: 9572f73ced79b710c4b1cd1875df432e655d08f3
