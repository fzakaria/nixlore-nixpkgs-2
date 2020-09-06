From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: remove dependency to utillinuxMinimal
Date: Sun, 06 Sep 2020 15:25:35 +0000
Message-ID: <97294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97294
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Try to fix #65363

[Kernel docs](https://www.kernel.org/doc/html/v5.2/process/changes.html) listed `utillinux` under section `System utilities` instead of `Kernel compilation`. So `utillinux` (or `utillinuxMinimal`) should not be a build dependency of kernel image.

Current `linux` (5.4.59) can be built successfully without `utillinuxMinimal`. The output bzImage has exact the same size as before (4,786,560 B), but with some bytes differs. Not sure why it changes.

@flokli Does PR trigger build tests over all dependent paths? It's such a mass build for myself.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
    - `linux`
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97294
base-commit: 126197c1d4ebd65b2b9bdaf549710581c1872ebf
