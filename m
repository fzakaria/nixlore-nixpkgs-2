From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {partition-manager,libsForQt5.kpmcore}: 3.3.1 -> 4.2.0 and fix build
Date: Mon, 22 Feb 2021 17:35:08 +0000
Message-ID: <114016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114016
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix build failure and bump version of  `partition-manager` and `libsForQt5.kpmcore`.

`partition-manager` changed to polkit and droped the old kdesu impl.
It now requires polkit actions and dbus service, provided in `kpmcore`, to be installed.
So in this PR, a nixos module `programs.partition-manager.enable` is introduced. It should be enabled to make `partition-manager` work correctly. Note that password is still required every time launching it.

Fix #76415. Fix #113942.
Close #61077. (staled for a long time)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - kpmcore: 294.1M -> 327.8M
  - partition-manager: 1.4G -> 1.5G
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114016
base-commit: 8b8680bbc808f6bfee3913061739ad59388ace5b
