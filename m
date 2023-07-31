From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: Fix icon name
Date: Mon, 31 Jul 2023 03:29:17 +0000
Message-ID: <246289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246289
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at official vscode *.deb packages, the icon are named as vscde, vscode-insiders, etc. Let's follow that to make third-party icon theme users happy.

ref: https://az764295.vo.msecnd.net/stable/2ccd690cbff1569e4a83d7c43d45101f817401dc/code_1.80.2-1690491597_amd64.deb
ref: https://az764295.vo.msecnd.net/insider/9800cf6dd6bf4634889d60720ef46a400f3a7298/code-insiders_1.81.0-1690547214_amd64.deb
ref: https://github.com/VSCodium/vscodium/releases/download/1.80.2.23209/codium_1.80.2.23209_amd64.deb

Example:

![](https://github.com/NixOS/nixpkgs/assets/20080233/27e90338-821f-4d00-a0ed-f3f2ebc02506)

After this change, with Adwaita icon theme (which itself does not provide a vscode icon):

![](https://github.com/NixOS/nixpkgs/assets/20080233/5c1be04f-85b3-45c0-aa88-4a18fea06736)

With Colloid icon theme:

![](https://github.com/NixOS/nixpkgs/assets/20080233/1de6159c-7be0-429d-9376-51cba724bd25)

Looking how gentoo packages vscode, they are doing the same:

- https://github.com/gentoo/gentoo/blob/bd298bdb1d8ee6ab61f3fadb9cc2d5169daf84c0/app-editors/vscode/files/vscode.desktop
- https://github.com/gentoo/gentoo/blob/bd298bdb1d8ee6ab61f3fadb9cc2d5169daf84c0/app-editors/vscode/vscode-1.80.2.ebuild#L115

Fixes: #243513

passthru.tests are [failing on master](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.vscode-remote-ssh.x86_64-linux) and are unrelated.

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246289
base-commit: 59d07d970b9cf173efe46584f1ed8e8090adba5a
