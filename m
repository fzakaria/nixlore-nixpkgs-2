From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Add support for Plasma Mobile
Date: Sat, 01 May 2021 01:46:57 +0000
Message-ID: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**:heavy_check_mark: This is pretty much ready for a final review.**

Note that the first chunk of commits is in:

- Be mindful about reviews that should go in #130151.

This includes work form #58370. Thank you @Slabity.

### What this is

This includes the "basic" set of released applications from the Plasma Mobile project. In addition to the shell configuration, and the NixOS configuration to use Plasma Mobile.

### Known issues

Probably not specific to Plasma Mobile

 - ~~Notifications are "full-screen", probably is the same issue as #118650~~ As expected, fixed with the same solution that fixes #118650.
 - ~~Night colors not working #117036~~ Fixed

Probably specific to Plasma Mobile

 - Long clicking the wi-fi icon goes to the main settings menu (I assume it should go to some sort of network configuration utility) (unclear)
 - ~~Forced numeric passwords!!!!!~~ This is an upstream issue.

### Things done

 - Testing with https://github.com/NixOS/mobile-nixos/pull/351, which works with the UEFI VM, *and* on hardware on a Pine64 Pinephone.
 - [A standard NixOS VM](https://gist.github.com/67692b13614a50f0f485e2316bfc7092)
 - A pinephone

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121345
base-commit: e65a0f3f980abdc802b9f93bdb1b67a326cdb9c8
