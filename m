From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "systemd: build with cryptsetup and cryptsetup-generators"
Date: Sat, 29 Aug 2020 03:07:34 +0000
Message-ID: <96575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96575
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/96479 (hopefully)

This reverts commit 72c8ed038946850d345db13f30e259a368d7c3c5.

###### Motivation for this change

`unstable` is blocked by https://github.com/NixOS/nixpkgs/issues/96479

This is a quick hacky fix only -- there is clearly some strange interaction between `systemd-udevd` and `cryptsetup` caused by 72c8ed038946850d345db13f30e259a368d7c3c5.

###### Things done

I'm currently running
```
$ nix-build -I "nixpkgs=$(pwd)" nixos/tests/installer.nix -A 'luksroot'
```
However, my machine is taking a while with it as it is rebuilding systemd. I'll update this PR once it completes.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96575
base-commit: eb86495d7cc3f01f1eb97af365665905d3a8cbe2
