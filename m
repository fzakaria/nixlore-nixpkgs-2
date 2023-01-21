From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] League of Moveable Type fonts: update
Date: Sat, 21 Jan 2023 14:16:27 +0000
Message-ID: <211936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211936
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Related: #204925

For fonts that already were a separate package, migrate them to `stdenvNoCC` (orbitron, raleway). Add the rest as separate package.

Currently, fonts are unavailable from their website, I think they moved them to GitHub, which means today those fonts cannot be rebuilt without `tarballs.nixos.org`.

The league-of-moveable-type collection was change to be a `symlinkJoin`.

Pinging @bergey and @Profpatsch as maintainers of the collection package: I didn't know if you wanted to be maintainer of each individual package so I took the conservative approach.

@Profpatsch I also migrated the Raleway font from the `impallari` repo to the `theleagueof` one, since it is the most recent one. I think they just added a variable font.

Pinging @leenaars as maintainer of Orbitron, I changed the date and the date format for coherence, if that's okay with you.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - They show up under `gnome-font-viewer`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211936
base-commit: 3c6cb991d1375c899d7ac7cedd8eb6b3aadf0896
