From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclib: 20190909 -> 20210625, import sage update patch
Date: Wed, 19 May 2021 14:53:35 +0000
Message-ID: <123692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123692
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package update.

This employs the same "`fetchpatch` to fetch a diff from `sagetrac-mirror`" strategy used in #122624 because the [eclib Sage update ticket](https://trac.sagemath.org/ticket/31443) was [positively reviewed](https://trac.sagemath.org/ticket/31443#comment:91) but has not been merged yet. I am not in a hurry to get this in 21.05 because I think few (if any) people use eclib outside Sage, and since Sage 9.3 ships with eclib 20190909 no one expects a more recent version. But I am not the best person to decide this, so here's a PR to make all options available.

Fixes #114960.

(I didn't check if the diff/patch distinction matters this time. `.diff` just seemed better because there were 20-ish commits in the Trac ticket.)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123692
base-commit: b499c7de5ba0ea331062d35ffdaf02675151cc16
