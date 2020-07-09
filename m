From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: add options for hardware watchdog management
Date: Thu, 09 Jul 2020 01:47:03 +0000
Message-ID: <92759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92759
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'd like to have systemd manage a watchdog device on one of my machines without having to write the appropriate lines into extraConfig. These options should also appear during a search for "watchdog" in NixOS options, which is what prompted me to figure out how to do this manually.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

See https://www.freedesktop.org/software/systemd/man/systemd-system.conf.html#RuntimeWatchdogSec= for a guide on the options being set here. I have a couple of questions:

1) The options have the suffix "Sec=" but expose a more general duration instead; is the "runtimeTime" and etc suffix I've chosen appropriate or should I go with what systemd uses: "runtimeSec"?

1) I know there are ways to type check a unit and it would probably be smart to check for a valid unit suffix on user inputs, but I'm unsure how to do so. Any pointers would be appreciated!

/cc @grahamc per our conversation in #nixos-systemd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92759
base-commit: cb330dafd585849af115509b84eac482d2556375
