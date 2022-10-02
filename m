From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.tox: drop toml, use tomli for Python < 3.11
Date: Sun, 02 Oct 2022 02:30:10 +0000
Message-ID: <194020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194020
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In version 3.26.0, the tox package switched from using the toml library to using either tomli or the Python 3.11 built-in tomllib one; see e.g. https://github.com/tox-dev/tox/commit/6b76e18fcaa7c9610b642555bcb94aab1d37f2b3

For an example of Tox failing when trying to parse a pyproject.toml file without this change, see the tox-delay.nix file at https://gitlab.com/ppentchev/utf8-locale/-/commit/fb25e83decb3e349fcced0c368cd25e70c263f2b (passing `--arg pkgs 'import <nixpkgs> {}'` to nix-shell)

This is my first attempt to contribute to the Nix ecosystem, so, in all probability, I have not done everything right. Thanks in advance for your time and attention, and keep up the great work!

###### Description of changes

Drop toml from tox's build inputs, add tomli instead for Python < 3.11.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: apache-airflow, devpi-server, privacyIDEA, and skyfield failed for unrelated reasons.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194020
base-commit: 8e0f159ff2d17faabbce0d60b14f50710e882eab
