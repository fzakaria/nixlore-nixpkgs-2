From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hplip: hardcode ppdc path to fix #44230 and add -n to gzip to improve reproducibility
Date: Wed, 30 Jun 2021 20:24:44 +0000
Message-ID: <128812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128812
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ppdc: Warning - overlapping filename can be ignored
https://bugs.launchpad.net/hplip/+bug/1756967
```
ppdc: Warning - overlapping filename "ppd/hpijs/hp-color_laserjet_3500-hpijs.ppd".
ppdc: Warning - overlapping filename "ppd/hpijs/hp-color_laserjet_3500n-hpijs.ppd".
ppdc: Warning - overlapping filename "ppd/hpijs/hp-color_laserjet_3550-hpijs.ppd".
ppdc: Warning - overlapping filename "ppd/hpijs/hp-color_laserjet_3550n-hpijs.ppd".
ppdc: Warning - overlapping filename "ppd/hpijs/hp-color_laserjet_3600-hpijs.ppd".
```
###### Motivation for this change
Closes #44230

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128812
base-commit: 6f01d19de9468cc60cb8922d6377621fde9a40d3
