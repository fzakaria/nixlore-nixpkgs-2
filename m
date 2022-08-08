From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages: set meta.mainProgram
Date: Mon, 08 Aug 2022 19:42:40 +0000
Message-ID: <185702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185702
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Continuation of #185618

Set `meta.mainProgram` to be able to use `lib.getExe` on them.

---

There are currently 300 ruby gems in nixpkgs:
``` nix
nix-repl> builtins.length (builtins.attrNames ruby.gems)
300
```
Out of 300 gems, 48 of them have a non empty `${drv}/bin/` directory:
``` nix
let
  gemBinDirs = builtins.mapAttrs (n: v: builtins.readDir "${v}/bin") ruby.gems;
  gemsWithExes = lib.filterAttrs (n: v: v != { } ) gemBinDirs;
in
nix-repl> builtins.length (builtins.attrNames gemsWithExes)
48
```
Out of those 48 gems with executables, 33 of them have an executable with the
same name as their `gemName`:
``` nix
let
  gemExeNames = builtins.mapAttrs (n: v: builtins.attrNames v) gemsWithExes;
  gemsThatHaveAnExeNamedAfterThemselves = lib.filterAttrs (n: v: builtins.elem n v) gemExeNames;
in
nix-repl> builtins.length (builtins.attrNames gemsThatHaveAnExeNamedAfterThemselves)
33
```
So we still need to explicitly set `meta.mainProgram` if applicable for 15 of them:
| gem name | exe names | `meta.mainProgram` | notes |
| -------- | --------- | ---------------------- | ----- |
| ZenTest  | [ "multigem" "multiruby" "unit_diff" "zentest" ] | "zentest" | |
| cocoapods | [ "pod" "sandbox-pod" ] | null | use `pkgs.cocoapods` instead |
| diff-lcs | [ "htmldiff" "ldiff" ] | null | main program could not be determined |
| parser | [ "ruby-parse" "ruby-rewrite" ] | "ruby-parse" | |
| paru | [ "do-pandoc.rb" "pandoc2yaml.rb" ] | null | main program could not be determined |
| prettier | [ "rbprettier" ] | rbprettier | |
| rack | [ "rackup" ] | rackup | |
| railties | [ "rails" ] | rails | |
| rest-client | [ "restclient" ] | restclient | |
| rouge | [ "rougify" ] | rougify | |
| rspec-core | [ "rspec" ] | rspec | |
| ruby-graphviz | [ "dot2ruby" "gem2gv" "git2gv" "ruby2gv" "xml2gv" ] | null | main program could not be determined |
| tiny_tds | [ "defncopy-ttds" "tsql-ttds" ] | null | main program could not be determined |
| treetop | [ "tt" ] | tt | |
| whois | [ "whoisrb" ] | whoisrb | |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/185702
base-commit: fb520531bbed31c8f4adbc9aa87a786eec2f51f7
