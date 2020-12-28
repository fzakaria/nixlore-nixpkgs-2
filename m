From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Mon, 28 Dec 2020 21:12:59 +0000
Message-ID: <107838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrades `moto` and adds a patch which removes `moto`'s dependency on `boto`. From https://github.com/spulec/moto/pull/3503:
> The boto library (long ago superseded by boto3) has not had an official
release in over two years or even a commit in the last 18 months. Importing
the package (or indirectly importing it by via moto) generates a deprecation
warning. Additionally, an ever-increasing number of moto users who have
left boto behind for boto3 are still being forced to install boto.

Also, boto is broken for python3.9, and moto is a dependency of pandas, so this meant that pandas was broken on python3. Since so many things depend on pandas, I have not built the entire set of dependencies. I assume it will be large.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107838
base-commit: b393356aeb284449ac49c94e645fe538e603589c
