From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: fix cross-compilation
Date: Sat, 18 Sep 2021 05:12:36 +0000
Message-ID: <138366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138366
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of patching the ld path, it's now specified as meson option.

###### Motivation for this change

Depends on https://github.com/NixOS/nixpkgs/pull/138303 for cross-compilation.
Fixes cross-compilation of systemd.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - [x] dbus
  - [x] glib 
- [x] Tested execution of all binary files (usually in `./result/bin/`) -> for aarch64 using qemu-aarch64
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

diffoscope between old and new native build does not show anything significant, but the output does slightly change for some reason (with content-addressed derivations).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138366
base-commit: fd1906bf26e86f1979468ef87978954dc7f1b2a2
