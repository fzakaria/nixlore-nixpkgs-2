From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby: Fix withPackages on darwin with makeBinaryWrapper
Date: Wed, 11 Jan 2023 16:33:48 +0000
Message-ID: <210228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210228
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

See also https://github.com/NixOS/nixpkgs/pull/161298

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

#### nixpkgs-review result
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   c07552f6f7d..851558501d2  master     -> refs/nixpkgs-review/0
$ git worktree add /home/user/.cache/nixpkgs-review/rev-baf1f1293b289ce53d9b660465cd68e1a3e00b96/nixpkgs 851558501d28bd3117010f71cd1afc7684394849
Preparing worktree (detached HEAD 851558501d2)
Updating files: 100% (33158/33158), done.
HEAD is now at 851558501d2 Merge pull request #210162 from r-ryantm/auto-update/cargo-geiger
$ nix-env --option system x86_64-linux -f /home/user/.cache/nixpkgs-review/rev-baf1f1293b289ce53d9b660465cd68e1a3e00b96/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff baf1f1293b289ce53d9b660465cd68e1a3e00b96
Automatic merge went well; stopped before committing as requested
When finished, apply stashed changes with `git stash pop`
$ nix-env --option system x86_64-linux -f /home/user/.cache/nixpkgs-review/rev-baf1f1293b289ce53d9b660465cd68e1a3e00b96/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages updated:
snmpcheck taoup

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/user/.cache/nixpkgs-review/rev-baf1f1293b289ce53d9b660465cd68e1a3e00b96/build.nix
2 packages built:
snmpcheck taoup
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210228
base-commit: 851558501d28bd3117010f71cd1afc7684394849
