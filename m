From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] protontricks: 1.4.2 -> 1.4.3
Date: Sun, 13 Dec 2020 02:01:09 +0000
Message-ID: <106800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106800
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrade to the latest version: https://github.com/Matoking/protontricks/releases/tag/1.4.3

Also, now uses steam-run to run Proton wine instead of wineWowPackages.minimal.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - `protontricks --help`
  - `protontricks --gui`
  - `protontricks 8190 d3dcompiler_43 d3dx10`
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  1.8G -> 2.3G (1.8 -> 4.1G without removing default build of wine from winetricks)
  Effectively 1.8G -> 459.6M, since anyone using protontricks should already have steam & it's runtime installed.
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106800
base-commit: 58cb5383869ced196b0b198a78daca08b63e958e
