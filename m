From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.nbval: Skip failing tests
Date: Fri, 21 May 2021 20:04:24 +0000
Message-ID: <123921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123921
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #122042

###### Motivation for this change

matplotlib likes to print warnings and the nbval tests are picky about there being no warnings. In this case matplotlib prints deprecation warnings because our version of IPython is too old and is calling deprecated matplotlib functions (see here for an actual solution: https://github.com/computationalmodelling/nbval/issues/167). This isn't the first time these tests have failed because of matplotlib warnings so it's easiest to just skip them.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@NixOS/nixos-release-managers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123921
base-commit: 5dbd28d75410738ee7a948c7dec9f9cb5a41fa9d
