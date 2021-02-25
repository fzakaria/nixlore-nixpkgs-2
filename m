From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] boost: fix cross-compile support
Date: Thu, 25 Feb 2021 20:51:21 +0000
Message-ID: <114411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes cross-compile support for `boost`. Fixes #96336.

This PR is just to speed up #105478 since it is stalled for months. Changes requested are applied.

Tested to be built successfully: (on 8d46a65f63226c50d3c73ea309e7e35453c7d5fc)
- `boost{15x,16x,17x}` (not changed)
- `pkgsCross.aarch64-multiplatform.boost{15x,16x,17x}`
- `pkgsCross.riscv64.boost17x`

Related: #101651
Closes: #105478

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

cc @hlandau @veprbl @r-burns

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114411
base-commit: 4e365df3c87248d6e677ea05c1e479a42929d329
