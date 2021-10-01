From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libsmu: init at 1.0.3
Date: Fri, 01 Oct 2021 18:26:52 +0000
Message-ID: <140185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with optional python module as python.pkgs.pysmu

###### Motivation for this change
library for interacting with the Analog Devices [ADALM1000](https://wiki.analog.com/university/tools/m1k) USB SMU hardware

needed to run AD's [alice](https://github.com/analogdevicesinc/alice) software
(which i'm able to run with `nix-shell -p 'python38.withPackages(ps: with ps; [ pysmu numpy tkinter ])'`, but haven't figured out how to package yet)
also needed for AD's [pixelpulse](https://github.com/analogdevicesinc/Pixelpulse2) software (which i'm also trying to package [here](https://github.com/evils/nixpkgs/tree/ad-alice))

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140185
base-commit: 946802dc3ac55acaf2528a62f1e11784e1c02d65
