From: "bheesham" <bheesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ec2instanceconnectcli: 1.0.2 -> 1.0.3
Date: Sat, 08 Apr 2023 03:49:26 +0000
Message-ID: <225255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225255
X-GitHub-Login: bheesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

output of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
`
```
; nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0


$ git worktree add /home/bheesham/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2/nixpkgs 200c9183806b888894265b7ae47d84a61361232a
Preparing worktree (detached HEAD 200c9183806)
Updating files: 100% (34397/34397), done.
HEAD is now at 200c9183806 Merge pull request #224534 from developer-guy/feature/bom-upgrade
$ nix-env --option system x86_64-linux -f /home/bheesham/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/bheesham/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
2 packages updated:
python310Packages.ec2instanceconnectcli (1.0.2 → 1.0.3) python311Packages.ec2instanceconnectcli (1.0.2 → 1.0.3)

$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/bheesham/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2/build.nix
2 packages built:
python310Packages.ec2instanceconnectcli python311Packages.ec2instanceconnectcli

error: build log of '/nix/store/inq4zj8k288wy01xz9krvp3m881ian63-python3.10-ec2instanceconnectcli-1.0.3.drv!*' is not available
$ /nix/store/nnznavnhyli08264apz6lanbjza48si1-nix-2.13.2/bin/nix-shell /home/bheesham/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2]$ 

[nix-shell:~/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2]$ 

[nix-shell:~/.cache/nixpkgs-review/rev-2cd14d77467a64cd0985e4d2a74df0c9a0eeccd8-2]$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225255
base-commit: 427dfae8aed3b2e978245359265e4337dc5caf59
