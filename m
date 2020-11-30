From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Cross-compile configuration for reMarkable 2 tablet
Date: Mon, 30 Nov 2020 08:42:54 +0000
Message-ID: <105432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105432
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Following in the footsteps of @siraben's work in https://github.com/NixOS/nixpkgs/pull/102503, add toolchain support for the reMarkable 2 tablet:

- `lib.systems.examples.remarkable2`
- `lib.systems.platforms.zero-sugar`

Where the platform differs from `zero-gravitas` is the target machine-specific options, which support the i.MX 7Dual in the reMarkable 2. In particular, imx7d gains the extra features of the `armv7ve` arch and an upgrade to the VFPv4 FPU. Otherwise, this is a copy-paste of the reMarkable 1 configuration.

This has been tested by installing Nix on the tablet and using `nix-copy-closure` to install cross-compiled packages. Packages tested so far:

- hello
- nix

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105432
base-commit: 24eb3f87fc610f18de7076aee7c5a84ac5591e3e
