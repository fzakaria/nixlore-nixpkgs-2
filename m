From: "philclifford" <philclifford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quickemu: 4.6 -> 4.7
Date: Thu, 04 May 2023 13:48:41 +0000
Message-ID: <229904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229904
X-GitHub-Login: philclifford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/quickemu-project/quickemu/releases/tag/4.7
Updated package with small fixes, support for updated and additional OS images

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
```
nix run nixpkgs#nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /home/phil/.cache/nixpkgs-review/rev-c58063e61b09f76e704733e5e9b8d79eb9e521ca/nixpkgs 12a2201d6199684a751e22e0c2073b703a028030
Preparing worktree (detached HEAD 12a2201d619)
Updating files: 100% (34854/34854), done.
HEAD is now at 12a2201d619 Merge pull request #229780 from NixOS/home-assistant
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/phil/.cache/nixpkgs-review/rev-c58063e61b09f76e704733e5e9b8d79eb9e521ca/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff c58063e61b09f76e704733e5e9b8d79eb9e521ca
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/phil/.cache/nixpkgs-review/rev-c58063e61b09f76e704733e5e9b8d79eb9e521ca/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
quickemu (4.6 → 4.7)

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/phil/.cache/nixpkgs-review/rev-c58063e61b09f76e704733e5e9b8d79eb9e521ca/build.nix
1 package built:
quickemu

$ /nix/store/r9aa2s9bp4z27q149h6dii92d0j1gvfs-nix-2.13.3/bin/nix-shell /home/phil/.cache/nixpkgs-review/rev-c58063e61b09f76e704733e5e9b8d79eb9e521ca/shell.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229904
base-commit: 12a2201d6199684a751e22e0c2073b703a028030
