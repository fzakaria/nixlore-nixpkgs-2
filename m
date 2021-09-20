From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bottles: 2021.7.14-treviso -> 2021.9.14-treviso
Date: Mon, 20 Sep 2021 00:36:03 +0000
Message-ID: <138594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138594
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new dependency `patool` as it's now needed during runtime.

###### Motivation for this change
Update to latest release.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 30, done.
remote: Counting objects: 100% (24/24), done.
remote: Compressing objects: 100% (11/11), done.
remote: Total 30 (delta 15), reused 14 (delta 13), pack-reused 6
Unpacking objects: 100% (30/30), 224.55 KiB | 782.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   9f761047cc4..b7255cd8b96  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-df00de53009d941f5417aa298761f558da758a5b-dirty/nixpkgs b7255cd8b96994ebfc20810f3cad4b6e871af7f4
Preparing worktree (detached HEAD b7255cd8b96)
Updating files: 100% (27893/27893), done.
HEAD is now at b7255cd8b96 Merge pull request #138542 from figsoda/cargo-tally
$ nix-env --option system x86_64-linux -f /home/asbachb/.cache/nixpkgs-review/rev-df00de53009d941f5417aa298761f558da758a5b-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138594
base-commit: b7255cd8b96994ebfc20810f3cad4b6e871af7f4
