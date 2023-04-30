From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fstrim: fix overriding the timer interval
Date: Sun, 30 Apr 2023 15:36:42 +0000
Message-ID: <229138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229138
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The intent behind the `fstrim` NixOS module is to enable the pre-existing `fstrim.timer`, and setting the interval of the timer. The latter is problematic: the `OnCalendar` systemd setting is *additive*. That means that the `fstrim` module added another interval while keeping the default weekly interval. I'm sure this is not the intended behavior. The change proposed in this PR makes the drop-in unit contain two `OnCalendar` settings: the first one clears all previous ones, the second one then adds the interval declared by the NixOS module.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - by cherry-picking the commit on top of nixos-22.11, building and applying the NixOS configuration, checking that the setting was correctly realized by looking at `/etc/systemd/system/fstrim.timer.d/overrides.conf` and consulting `systemctl show fstrim.timer`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229138
base-commit: 704e55fc33859cecc5d6a7ab86d5ad8ba0624879
