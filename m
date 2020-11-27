From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Fri, 27 Nov 2020 14:29:13 +0000
Message-ID: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A change made to the `makeDesktopItem` helper introduced by #105099 broke the build of some packages.

These packages used the `desktopItem.buildCommand` string to install their desktop files directly, instead of using the `desktopItem` output:

https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/applications/audio/goattracker/default.nix#L56
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/applications/networking/mailreaders/thunderbird/68.nix#L291
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L286
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/applications/office/softmaker/generic.nix#L114-L116
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/games/minecraft/default.nix#L114
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/games/xonotic/default.nix#L154
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/tools/misc/jdiskreport/default.nix#L41
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/tools/security/jd-gui/default.nix#L95

This PR adds the `copyDesktopItems` setup hook, which simplifies the process of adding desktop files to a package. It is invoked as a `postInstallHook` and will install the files given to the `desktopItems` attribute into the `out` output.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC: @flokli @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105151
base-commit: 36ff5e89c95c0023951479c32afaf753bc2b2f82
