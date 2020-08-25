From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable trifecta tests on AArch64, as they tend to fail and prevent the build
Date: Tue, 25 Aug 2020 13:42:01 +0000
Message-ID: <96287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96287
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Trifecta 2.1 doctests fail and prevent the build. More details about the bug here: https://gitlab.haskell.org/ghc/ghc/-/issues/15275 and here: https://github.com/NixOS/nixpkgs/issues/96154

My own motivation for this is that this seems to block building ShellCheck and by that, also this PR: https://github.com/NixOS/nixpkgs/pull/91295

A rebase of https://github.com/NixOS/nixpkgs/pull/96271 on the haskell-updates branch.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - [x] Not all, but pandoc, which is one of the reverse deps, and even that took the whole day on my Raspberry Pi 4.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96287
base-commit: 398d5f125b0a59baceaa29ffbd6745199200ad09
