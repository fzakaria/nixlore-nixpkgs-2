From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] serd + sord: support cross-compilation
Date: Sat, 02 Oct 2021 15:45:51 +0000
Message-ID: <140292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140292
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Support cross-compilation for these packages from drobilla. There are some more packages to be done, but those have a dependency on gtk2, which currently doesn't cross-compile (I have a patch in my tree to be upstreamed...).

(those TBD packages are lilv and sratom for those wondering)

It seems like those cross-compilation flags are not supported in most packages using waf (to me), so the hook is slightly weird to me (maybe explicitly adding might be better even). However, I haven't actually checked how much packages do vs. don't, so let's just enable adding the flags for now.

Tested building and executing `pkgsCross.aarch64-multiplatform.{sord,serd}`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) -> via qemu-aarch64
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140292
base-commit: 79f1fdbf9d54d708111d9f28b0f3da536bebd1e1
