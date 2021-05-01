From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 15:42:19 +0000
Message-ID: <121402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
i want liquidctl to work because i use it

###### Things done
init python.pkgs.i2c-tools with pkgs.i2c-tools' source
switch pkgs.i2c-tools to use git and separate the man page (i wanted to try their latest commit, and git source is preferred?)

bump liquidctl to 1.6.1, which was released today :) (at the same time 1.5.2 was released, (is 1.6.x a new API?))
add the new python.pkgs.i2c-tools package as an input as it has been required since 1.5.0 (this broke our package)
installed man page in separate output
installed upstream available bash completion and udev rules file
add commented out stuff for running upstream's test to make it clear they're there, though i couldn't get them to work (tries to find or create /var/run/liquidctl?)

add myself as a maintainer

(i'd like all of the python stuff in $out/lib in a $dev output as i only need the bin, udev and maybe bash completion in $out)
(this is mostly because i don't consider this a python module (and hadn't put mine in pkgs/development/python-modules/)

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - Result of `nixpkgs-review pr 121402` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil

  11 packages built:

- clight
- clightd
- ddcui
- ddcutil
- enlightenment.enlightenment
- i2c-tools
- powerdevil (libsForQt5.powerdevil)
- liquidctl (python38Packages.liquidctl)
- python38Packages.i2c-tools
- python39Packages.i2c-tools
- python39Packages.liquidctl

- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/5ixnilmy9sj8c7lfqa28nvfxdzfdy2nw-i2c-tools-4.2	   90563152` (before my changes)
  - `/nix/store/gagnmly43ljpvj47ap69xkppkh5pipcq-i2c-tools-4.2	   90545336`
  - `/nix/store/zwadh8zszr6h4rpd5z7dcccq67z2ac5z-i2c-tools-4.2-man	      17912`
  - `/nix/store/6b4q61k89mhv7na9fs66hd60dg5mrpr3-python3.8-i2c-tools-4.2	  155791960`
  - `/nix/store/rryxg2yzx5gqa6jnrszv5n10slfpz02q-python3.8-liquidctl-1.4.2	  219122272` (before build failure)
  - `/nix/store/picf5lr5kisg9pij3ppca81084n9qpj5-python3.8-liquidctl-1.6.1	  275119432`
  - `/nix/store/5s2gpa79cqh6ar6vgcqzmh3my04xmmz6-python3.8-liquidctl-1.6.1-man	       5024`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

ping @arcz (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121402
base-commit: 5ae90276c38faec9c1e18b5e7b71af9eebd1b2af
