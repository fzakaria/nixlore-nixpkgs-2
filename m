From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Wed, 08 Feb 2023 04:08:54 +0000
Message-ID: <215244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This updates [discourse](https://github.com/discourse/discourse) to 3.0.1, the latest stable release.

I did it approximately as follows:

1. Add a line in update.py to fix gem calls that break across lines ([this line](https://github.com/discourse/discourse-prometheus/blob/main/plugin.rb#L15-L16) in discourse-prometheus was causing it to fail.)
2. Run the update scripts:
    ```
    ./pkgs/servers/web-apps/discourse/update.py update v3.0.1
    ./pkgs/servers/web-apps/discourse/update.py update-plugins
    ./pkgs/servers/web-apps/discourse/update.py update-mail-receiver
    ```
3. Edit `pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix` to reference the platform-independent version of nokogiri and add the mini-portile2 dependency as suggested below. By default bundix selected the aarch64-linux hash, and the platform-independent gem did not build.
4. Test with `nix-build -j 1 --keep-failed -A nixosTests.discourse`

The tests pass when this commit is applied to the release-22.11 branch but NOT on master.  For a working version see https://github.com/pdg137/nixpkgs/tree/discourse-3.0.1-22.11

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215244
base-commit: 9630f025c684f0f6789c0e7f0b6a692a4b2cab03
