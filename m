From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openal: 1.19.1 -> 1.21.1
Date: Sat, 21 Aug 2021 15:05:47 +0000
Message-ID: <135081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135081
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changelog: https://github.com/kcat/openal-soft/blob/master/ChangeLog.

The main goal was to support cross-compilation, but it doesn't work due to the library using `<atomic>`, and that errors out with `cannot find gnu/stubs-32.h` for some reason. (note that 1.19.1 had a 'native-tools' target, but that was also not fully working as I'd like to.)

Anyhow, I did the update anyways, so let's share :hearts:.

If anyone has a clue on the cross-compilation stuff, please let me know.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I tested building minetest and executing it, the sound worked fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135081
base-commit: 2615ae99e585195bea4dcb19555acc1567d9730a
