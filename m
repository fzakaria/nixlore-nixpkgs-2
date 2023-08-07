From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 07 Aug 2023 16:42:52 +0000
Message-ID: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates GNOME desktop environment and its underlying platform to [45 series](https://release.gnome.org/45), some of the highlights (pain points) are:

- gnome-shell{,-extensions} now using ESModules
- gsettings-desktop-schemas 45 dropped window shading support
- Bumped API version: libmutter-13, sysprof-6, libpeas-2
- New core apps: loupe 45 and snapshot 45
- GJS using spidermonkey 115
- ~~Cairo was bumped from a 4-year-old version (1.16.0) to 1.18.0~~ Done separately in https://github.com/NixOS/nixpkgs/pull/257301
- xdg-desktop-portal 1.17 reworked how portal implementations are loaded

Current running evals:

360bbbce42a8215b35f297f42d3c878cdd79b724: https://hydra.nixos.org/eval/1801912?filter=x86_64-linux&compare=1801877

0edd45851f4dad51e068de409028d795e7a0b93a: https://hydra.nixos.org/eval/1802015?compare=1802011

## Test/contribute to this PR

> This will be merged soon, if you wish to review please do.

To switch your system to this branch:

- Pass `-I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/gnome.tar.gz` flag to `nixos-rebuild`
- Use `nixos-rebuild build-vm` to create a VM if you don't wish to test on physical machine
- With flakes, `nix flake update --override-input nixpkgs github:NixOS/nixpkgs/gnome`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247766
base-commit: dc7b3febf8d862328d8704de5c8437d2df442c76
