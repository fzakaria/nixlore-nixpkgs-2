From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] citrix_workspace: 21.09.0.25 -> 21.12.0.18
Date: Thu, 23 Dec 2021 23:39:15 +0000
Message-ID: <151928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151928
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Updated to most recent version
* Fixing #151885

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
```
✘ asbachb@nixos-t14s  ~/dev/src/nix/nixpkgs   update/citrix-workspace  nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
warning: The last gc run reported the following. Please correct the root cause
and remove .git/gc.log
Automatic cleanup will not be performed until the file is removed.

fatal: bad object worktrees/nixpkgs1/HEAD
fatal: failed to run repack

$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-a157a5de1b07b7af930d4eae12a3d70cf4f35d96/nixpkgs e976a7e860c35f3dbfec62ea9adc97f2a7956c47
Preparing worktree (detached HEAD e976a7e860c)
Updating files: 100% (29374/29374), done.
HEAD is now at e976a7e860c Merge pull request #152024 from Stunkymonkey/angelscript_2_22-refactor
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-a157a5de1b07b7af930d4eae12a3d70cf4f35d96/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff a157a5de1b07b7af930d4eae12a3d70cf4f35d96
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-a157a5de1b07b7af930d4eae12a3d70cf4f35d96/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
citrix_workspace_21_09_0 (init at 21.9.0.25)

1 package updated:
citrix_workspace (21.9.0.25 → 21.12.0.18)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/asbachb/.cache/nixpkgs-review/rev-a157a5de1b07b7af930d4eae12a3d70cf4f35d96/build.nix
2 packages built:
citrix_workspace citrix_workspace_21_09_0

$ nix-shell /home/asbachb/.cache/nixpkgs-review/rev-a157a5de1b07b7af930d4eae12a3d70cf4f35d96/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-a157a5de1b07b7af930d4eae12a3d70cf4f35d96]
```
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151928
base-commit: e998439b18cb2b3f495e8e58ebf9b0d60a4fc492
