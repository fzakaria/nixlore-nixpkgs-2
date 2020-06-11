From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Thu, 11 Jun 2020 01:49:44 +0000
Message-ID: <90115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Follow postfix documentation documentation how to enable tls
* Adding system trust store to so outgoing connections can be verified

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
[root@nixos:~/src/nix/nixpkgs]# nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (6.04 MiB download, 44.56 MiB unpacked):
  /nix/store/pbw1gdajhgw48wi8x7kr3c8mgvcl7asc-git-2.25.4
  /nix/store/pvzh7c4y6fqxs1p4swhb02l0qpsh4ayn-nixpkgs-review-2.3.1
copying path '/nix/store/pbw1gdajhgw48wi8x7kr3c8mgvcl7asc-git-2.25.4' from 'https://cache.nixos.org'...
copying path '/nix/store/pvzh7c4y6fqxs1p4swhb02l0qpsh4ayn-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 78, done.
remote: Counting objects: 100% (70/70), done.
remote: Compressing objects: 100% (20/20), done.
remote: Total 46 (delta 36), reused 34 (delta 24), pack-reused 0
Unpacking objects: 100% (46/46), 10.47 KiB | 25.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /root/.cache/nixpkgs-review/rev-6dfa1c839a1caff48343a33c5366b38d1abacf75-dirty/nixpkgs 580a0e52b1323b4693e9edbed1490830163c3d32
Preparing worktree (detached HEAD 580a0e52b13)
Updating files: 100% (21835/21835), done.
HEAD is now at 580a0e52b13 Merge pull request #89934 from zowoq/gogetdoc
$ nix-env -f /root/.cache/nixpkgs-review/rev-6dfa1c839a1caff48343a33c5366b38d1abacf75-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90115
base-commit: e0f07f9b8d737eff6d7f90847f8360afc79fb90a
