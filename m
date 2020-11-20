From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] all-packages.nix: Use GCC 8 as default for MIPS targets
Date: Fri, 20 Nov 2020 13:36:33 +0000
Message-ID: <104382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104382
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GCC 9 of nixpkgs doesn't build as MIPS cross-compiler.
> Partially reverts 8f729c0070ec3f78edadeaebcbd110257fe4577e .

###### Motivation for this change

As described in #103959 and #77732 it's currently not possible to create a cross-compiling environment for MIPS because the compilation of GCC 9 fails. Even updating to the latest stable version of `binutils` didn't solve the problems (please see #103959 for details).

This PR sets GCC 8 as default compiler of `stdenv`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/104382
base-commit: af6dbe82b41fe1f07682623c8b99630b210f11d6
