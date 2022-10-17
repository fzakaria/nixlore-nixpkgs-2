From: "B4rc1" <B4rc1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ulauncher: 5.12.1 -> 5.15.0
Date: Mon, 17 Oct 2022 12:08:22 +0000
Message-ID: <196410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196410
X-GitHub-Login: B4rc1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

For changelog see: https://github.com/Ulauncher/Ulauncher/releases

fixes https://github.com/NixOS/nixpkgs/issues/119350.

For the fix: the `0001-Adjust-get_data_path-for-NixOS.patch` is no longer needed, the application wont start with it applied as it is not able to find the data dir. Without it, it works just fine.

I also adjusted the `fix-path.patch` to work on the latest version.

Additionally, ulauncher now depends on `libX11` so I added it to `LD_LIBRARY_PATH` as passing it to `buildInputs` or `nativeBuildInputs` did not work.

I also set `WEBKIT_DISABLE_COMPOSITING_MODE=1` because if i dont set it, the settings wont show up for me. (see [this issue](https://github.com/Ulauncher/Ulauncher/issues/114) for the source of the workaround)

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196410
base-commit: 3b47c8889b927c3db2d67af05cedbc7d7e6a744a
