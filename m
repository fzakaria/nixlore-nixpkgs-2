From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] mercurial: 5.6 -> 5.8, oxidize
Date: Mon, 03 May 2021 19:01:01 +0000
Message-ID: <121611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121611
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Mercurial 5.8 is out. And so was 5.7.
* Add Rust support (for Linux, only, since there are dire warnings about it on other platforms). This speeds up some operations.
* Adds re2 for speedier regex evaluation.
* Compile the translations that are provided.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
      - Before: `/nix/store/q4xydpsb37149dl7xxvwp456c58x6hwb-mercurial-5.6         113840224`
      - After: `/nix/store/q3z0h1mwsyxi3kd77j65f8b9mawppga7-mercurial-5.8         131381528`
      - --> ~20MB increase
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121611
base-commit: 62f241d4457381b1a0cdd0903501ad5f90e888c1
