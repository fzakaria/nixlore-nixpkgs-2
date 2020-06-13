From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openjdk: 11.0.6 -> 11.0.7
Date: Sat, 13 Jun 2020 11:57:59 +0000
Message-ID: <90234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90234
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updated to latest release version.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
[root@nixos:~/nix/nixpkgs/pkgs/development/compilers/openjdk]# nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/j2gsdfiimrywkj0p5ir5cfs4q6ax068s-nixpkgs-review-2.3.1
copying path '/nix/store/j2gsdfiimrywkj0p5ir5cfs4q6ax068s-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 48, done.
remote: Counting objects: 100% (48/48), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 60 (delta 42), reused 43 (delta 42), pack-reused 12
Unpacking objects: 100% (60/60), 19.57 KiB | 217.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /root/.cache/nixpkgs-review/rev-890485a2bd8ab4318048e24987d91986a4758ed3-dirty/nixpkgs 1d924f0354ffb255e79ec2274f8ab72640f93a60
Preparing worktree (detached HEAD 1d924f0354f)
Updating files: 100% (21856/21856), done.
HEAD is now at 1d924f0354f Merge pull request #89772 from rnhmjoj/dnschain
$ nix-env -f /root/.cache/nixpkgs-review/rev-890485a2bd8ab4318048e24987d91986a4758ed3-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
```
[nix-shell:~/nix/nixpkgs/pkgs/development/compilers/openjdk]# java -version
openjdk version "11.0.7-internal" 2020-04-14
OpenJDK Runtime Environment (build 11.0.7-internal+0-adhoc..jdk11u-jdk-11.0.7-ga)
OpenJDK 64-Bit Server VM (build 11.0.7-internal+0-adhoc..jdk11u-jdk-11.0.7-ga, mixed mode)
```
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90234
base-commit: 1d924f0354ffb255e79ec2274f8ab72640f93a60
