From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.buildVenv: build a venv with Python
Date: Sat, 20 Feb 2021 13:56:16 +0000
Message-ID: <113780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113780
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function behaves like `withPackages`, however, it installs wheels
using `python3 -m venv`.

The following example installs the Nixpkgs pip and pytest in a venv:

    nix-build -E "((import ./. {}).python3.pkgs.buildVenv(ps: with ps; [ pip pytest ]))"

###### Motivation for this change

Simple example showing how we could use venv. Downsides with this approach:
- only wheels can be installed;
- everything `postBuild` is not considered, so wrapper arguments are not considered. As soon as we have declarative wrappers, we could utilize it here;
- wheels will be stored, taking extra space.
- extra venv will take additional space.

I don't think we should be using this in Nixpkgs, but it may be of use to users.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113780
base-commit: e59a33db58feb4d4c0c58cee6d859a85324110dc
