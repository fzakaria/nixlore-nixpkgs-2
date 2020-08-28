From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 28 Aug 2020 01:21:39 +0000
Message-ID: <96514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds System76's kernel modules to Nixpkgs.  These modules provide support for hardware in System76 computers, enabling multimedia keys and keyboard backlight keys.  This is split off from a PR of mine in the nixos-hardware repo [here](https://github.com/NixOS/nixos-hardware/pull/186), to move the drivers into Nixpkgs itself.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
  - I've been running these patches on 20.03 for ~5 months and they work fine on my darp6.
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - system76-dkms: 88K
  - system76-acpi-dkms: 32K
  - system76-io-dkms: 44K
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96514
base-commit: 32a898bb15408a944d0fd7d0071f3a52f54864d9
