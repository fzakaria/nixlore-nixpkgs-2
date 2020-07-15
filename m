From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nomad: add 0.12, multi-version support
Date: Wed, 15 Jul 2020 19:21:17 +0000
Message-ID: <93197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93197
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This commit adds Nomad 0.12 to nixpkgs, but introduces it as an
additional version that is available for install, while keeping 0.11 as
the default.

The reason for introducing it as a seperate version track is that it can
be dangerous to update to early versions of HashiCorp software, and this
allows users to gradually update their Server/Client nodes as required.

My plan for version support is Last 0.x, Current 0.y, and Beta 0.z, with
the `nomad` tag updating to `current` when the current release reaches
some level of stability (around 0.y.2-3 or so).

This is my first time with a contribution that is outside of
adding/updating modules/packages, so let me know if this should have a
different commit structure.

Thanks!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93197
base-commit: 3fab3cc2fb2131ec10be19d3f2c4cf0c29737e79
