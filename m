From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Sat, 26 Sep 2020 14:10:47 +0000
Message-ID: <98865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Getting some tests done with the newest upstream patches without a lot of fiddling around.

###### Things done
Added a new function `linux_next` and a corresponding `linuxPackages_next`. These take a as an argument a set containing a date, a hash and maybe a version string (if `linux_testing` and the upstream RC version differ).

usage:
```
  boot.kernelPackages = pkgs.linuxPackages_next {
#   date = "20200924";
#   sha256 = "0r0vpa7k7pw6kq5200p9bf0xnmlya14lirdlbf6zmb9l04lcxxd3";
    date = "20200925";
    sha256 = "08kna2qn32ds8fs45gh74i0n9l8nx7ng3gj8rk58v4sip69snzgh";
#  version = "5.9.0-rc6-next";
  };
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98865
base-commit: 89b4d1741bf4c8ccc091923fe44bb4ffee30e600
