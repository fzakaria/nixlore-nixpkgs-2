From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sumneko-lua-language-server: 2.4.1 -> 2.4.2
Date: Mon, 11 Oct 2021 12:34:40 +0000
Message-ID: <141254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141254
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After a few attempts I got the package finally working again. There are two main.lua files now and the first one sets up the `package.path`. The files need to be put into the correct directory hierarchy. I ended up translating the `package()` phase from the official Arch [PKGBUILD](https://github.com/archlinux/svntogit-community/tree/packages/lua-language-server/trunk
) which did the trick. This has the advantage that in the future we can simply diff our version against the Arch one if they happened to be faster than us.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141254
base-commit: 80d606efb79adc59caba44dc31706efc993a1878
