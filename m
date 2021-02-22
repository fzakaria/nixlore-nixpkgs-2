From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Mon, 22 Feb 2021 19:04:34 +0000
Message-ID: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As detailed in #100655, Proton 5.13 and onward, due to the addition of pressure-vessel, stopped working on NixOS. pressure-vessel implements its own wrapping and distribution logic, and assumes an FHS-compatible environment all across its inner workings. As such, the old way we wrapped Steam was no longer enough. It's still backwards compatible, to allow older Proton to work (maybe some optimization could be done with the knowledge learned here, though). This PR's purpose is to get newer Proton working, hopefully to the same extent it works on other typical FHS distributions.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----

- Tested various 64 and 32 bit games on nvidia (@LuigiPiucco) and amdgpu (@ashkitten);
- Used official (5.13 and Experimental) and unofficial (GE 5.21 and GE 6.1) Proton versions;

###### Additional details

A key component of how pressure-vessel works is `ld.so.cache`. Since neither NixOS nor our Steam bwrap provided one, it failed in multiple ways to find libraries. A cache was added to the bwrapping expression, along with a change to merge `share` folders of 32 and 64 bit packages, preferring 64 bit for conflicting files. This was to bring things like ICDs for both architectures. Environment variables and a few libraries were added to Steam's bwrap, and so were the system's graphics drivers. To this end, the `programs.steam` module was complemented, to add a version of Steam with appropriate drivers to `systemPackages`. As such, it is best to add Steam through `programs.steam.enable = true`, not by making it system-wide yourself.

Possible improvements to this PR include trying to find a better way to pass the system's drivers in a way that pressure-vessel will find them, allowing steam to be added and work without activating the module, and checking documentation to see if already points to `programs.steam`.

Fixes #100655.
Fixes #106571.
Fixes https://github.com/NixOS/nixpkgs/issues/103547

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114024
base-commit: bb99ddeecb7121a1237592cd74c597f1a0177a21
