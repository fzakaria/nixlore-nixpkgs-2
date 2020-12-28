From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Mon, 28 Dec 2020 21:56:08 +0000
Message-ID: <107845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In my current job, openbabel is used quite heavily. The current nixpkgs version is out of date, and doesn't include the python bindings which are heavily used in theoretical chemistry (in pymatgen, for example). I felt like my openbabel nix expressions might be useful for others.

###### Things done

- Bumped openbabel to latest version (3.1.1)
- Build the python bindings. It would be relatively easy to include an argument `pythonBindings ? True`, but as far as I am aware, openbabel is predominantly used as a python module these days. Moreover, there is no appreciable difference in compile time.
- `from openbabel import openbabel` is working correctly, but `from openbabel import pybel` needs some environment variables to be set as in `openbabel-bindings/default.nix`. I have been working around this by setting them explicitly in my working shell.nix. Fixing this would probably require a patch to openbabel itself.

This is my first PR to nixpkgs, so any feedback and suggestions would be be greatly appreciated! 

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107845
base-commit: 6ec4a219ce75db09cec14247e29dddf1b055bf0d
