From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] foot: 1.5.1 -> 1.6.2
Date: Sun, 20 Dec 2020 16:26:29 +0000
Message-ID: <107265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107265
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

[Changelog](https://codeberg.org/dnkl/foot/releases/tag/1.6.0)

* fix build with `clangStdenv`
* support foot's PGO build
  * enable by default if gcc is used (there are some unresolved warnings
    with clang which need to investigated if they are detrimental, but
    it works all in all)
  * build *should* be deterministic with PGO as we use an input file which
    is generated with the same seed everytime.
* apply nixpkgs-fmt

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

Supersedes #106529.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107265
base-commit: 2a058487cb7a50e7650f1657ee0151a19c59ec3b
