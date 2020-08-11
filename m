From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-install: add support for flakes
Date: Tue, 11 Aug 2020 16:02:04 +0000
Message-ID: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Use `nixos-install` with a `flake.nix`.

###### Things done
I've just copied code from `nixos-rebuild`, not sure whether all this is correct.

- [X] Add support for `--flake` and other options like in `nixos-rebuild`.
- [X] Quote variables to please ShellCheck (I hope I've not done any mistake in doing so).
- [X] Pass `pkgs.nixFlakes`'s `nix` prepended on `PATH`, to be used only when `--flake` is involved. This avoids adding all `nixUnstable`'s closure to `nixos-install`.
- [X] Pass `--experimental-features 'nix-command flakes'` to `nix` when using `--flake` in `nixos-install` and `nixos-rebuild`.
- [X] Document `--flake`.
- [X] Fix documentation by using the URI fragment syntax.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/95194
base-commit: 01ed700247e159db0ed8c5e2cff1fed9af582946
