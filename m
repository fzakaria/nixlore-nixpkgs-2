From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.greenlet: 0.4.16 -> 0.4.17"
Date: Thu, 19 Nov 2020 23:32:41 +0000
Message-ID: <104327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104327
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This reverts commit 4bfbcbeb383e442bb9b60d82fc401340bc38536a.

0.4.17 can cause segfaults, and some packages such as `dulwich`
will fail during tests

made an upstream issue here: https://github.com/python-greenlet/greenlet/issues/217

closes: #104275

did `git bisect` to locate this offending commit:
```
4bfbcbeb383e442bb9b60d82fc401340bc38536a is the first bad commit
commit 4bfbcbeb383e442bb9b60d82fc401340bc38536a
Author: Frederik Rietdijk <fridh@fridh.nl>
Date:   Sun Oct 25 10:06:52 2020 +0100

    python3Packages.greenlet: 0.4.16 -> 0.4.17

 pkgs/development/python-modules/greenlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
bisect run success
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104327
base-commit: af787d41a536ccf8f7919e819a53fe476f2b53a7
