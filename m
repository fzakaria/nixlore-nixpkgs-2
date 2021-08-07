From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sat, 07 Aug 2021 05:04:55 +0000
Message-ID: <132974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The actual isso derivation does not generate javascript files which are needed to use the system properly. In addition a module was created to provide simple configuration in NixOS.

see #129277

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
 asbachb@nixo-t14s  ~/dev/src/nix/nixpkgs   bugfix/isso-129277  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (3.25 MiB download, 15.30 MiB unpacked):
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 756, done.
remote: Counting objects: 100% (523/523), done.
remote: Compressing objects: 100% (59/59), done.
remote: Total 756 (delta 464), reused 509 (delta 460), pack-reused 233
Receiving objects: 100% (756/756), 721.31 KiB | 1.55 MiB/s, done.
Resolving deltas: 100% (508/508), completed with 198 local objects.
From https://github.com/NixOS/nixpkgs
   2c79ed45859..d6732c5f6a9  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-e64d9deedc4ab4bccecb8a5aec7267b0155404c3-dirty/nixpkgs d6732c5f6a90f8edfbc5304053c2e31cf73589f4
Preparing worktree (detached HEAD d6732c5f6a9)
Updating files: 100% (27335/27335), done.
HEAD is now at d6732c5f6a9 python3Packages.loca: init at 2.0.1
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-e64d9deedc4ab4bccecb8a5aec7267b0155404c3-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132974
base-commit: 2f6575519f1ffb7cdcd7cd672ee25e5c8f9c1288
