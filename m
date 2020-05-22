From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 22 May 2020 05:42:56 +0000
Message-ID: <88577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
no one appears to be against to the solution reached in #87979

closes #87831

###### Things done
add package set `pkgs.sway-contrib` containing
`sway-contrib.grimshot`, a screenshot utility
with an alias for `pkgs.grimshot` as this is a fairly fleshed out tool  

`sway-contrib.inactive-windows-transparency`, a script that makes inactive windows transparent

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/ra8b9q1ihdnp04595ahdl6iczg08drgm-grimshot-2020-05-08	  101551232`
  - `/nix/store/hd48r6ss5lpvgqch663z1alnbf6s4p72-python3.7-sway-inactive-windows-transparency-1.4	  107722384`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notes
`grimshot` may get a rotated screen wrong due to bugs in dependencies that have been fixed upstream
`inactive-windows-transparency` leaves the last active window on a secondary screen active https://github.com/swaywm/sway/issues/5372

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88577
base-commit: ea76532bc86185192fbfbfba82d6c5b375f5f870
