From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-lldb: Switch to LLDB from LLVM 13
Date: Thu, 28 Oct 2021 00:45:57 +0000
Message-ID: <143256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143256
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 1.6.8 version of the extension, the author switched to LLVM 13. This
was necessary because the previously-released v1.6.7 version using LLVM
12 was broken.

See https://github.com/vadimcn/vscode-lldb/issues/527 for an example.

However, just upgrading the extension to 1.6.8 as nixpkgs has done is
not enough because we patch the LLDB being used to something that works
on NixOS. This _wasn't_ updated and still pointed at LLDB from LLVM 12.

The author is not updating the LLDB sources fork so I initially was
going to point at the official rustc fork though that'd require building
LLDB. Instead I just tried using the LLDB from nixpkgs directly and it
seems to be working. If someone spots some breakage, we should go back
to overriding the LLDB to point at the rustc fork. I'm not sure if they
are diverging at this moment.

I have confirmed locally that with this change, breakpoints work again
in Rust programs with the extension.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143256
base-commit: 8e440f1776cc7e740ab43c258fabb1f59d9c4cc0
