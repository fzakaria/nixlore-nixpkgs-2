From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Mon, 22 Jun 2020 16:11:27 +0000
Message-ID: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the ability to set a configuration limit for the raspberry pi
firmware as well, so we can change the
boot.loader.raspberryPi.uboot.configurationLimit option to
boot.loader.raspberryPi.configurationLimit and use it for both uboot and
the raspberry pi firmware.

It also fixes a bug where not everything in /boot/old would be cleaned
up.

In addition, this passes shellcheck with no errors, and runs shellcheck
as a part of the build.

###### Motivation for this change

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
GitHub: https://github.com/NixOS/nixpkgs/pull/91295
base-commit: 0bb1b894aa36f39262841778390fa05f8f59a4d1
