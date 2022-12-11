From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbeans: 15 -> 16
Date: Sun, 11 Dec 2022 14:13:03 +0000
Message-ID: <205635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205635
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updated to latest release.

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
```console
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 256, done.
remote: Counting objects: 100% (221/221), done.
remote: Compressing objects: 100% (104/104), done.
remote: Total 256 (delta 153), reused 159 (delta 112), pack-reused 35
Receiving objects: 100% (256/256), 443.44 KiB | 173.00 KiB/s, done.
Resolving deltas: 100% (154/154), completed with 52 local objects.
From https://github.com/NixOS/nixpkgs
   cbd66894e60..bee0009e1e7  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-adf4a46812b6eb3353c942fef18c9dc19414a3db/nixpkgs bee0009e1e704fdeaf56ee9f1999e2e56b29c831
Preparing worktree (detached HEAD bee0009e1e7)
Updating files: 100% (32848/32848), done.
HEAD is now at bee0009e1e7 Merge pull request #205480 from trofi/ocaml-4_00_1-without-xlibsWrapper
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-adf4a46812b6eb3353c942fef18c9dc19414a3db/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff adf4a46812b6eb3353c942fef18c9dc19414a3db
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-adf4a46812b6eb3353c942fef18c9dc19414a3db/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
netbeans (15 → 16)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/asbachb/.cache/nixpkgs-review/rev-adf4a46812b6eb3353c942fef18c9dc19414a3db/build.nix
1 package built:
netbeans

$ /nix/store/ky430fi047b2m8h28bn1hbjyhl9y5i6h-nix-2.12.0/bin/nix-shell /home/asbachb/.cache/nixpkgs-review/rev-adf4a46812b6eb3353c942fef18c9dc19414a3db/shell.nix
```
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205635
base-commit: acab62a06de3321366f2acbdfee50face80e2ac2
