From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libopenmpt: default to supporting pulseaudio
Date: Sat, 18 Sep 2021 00:40:11 +0000
Message-ID: <138345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138345
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

see: https://github.com/NixOS/nixpkgs/issues/138332

When #136735 was merged, it included this as a new input for libopenmpt:

`usePulseAudio ? config.pulseaudio or false`

Any user that had `config.pulseaudio = true` set, will start having to build libopenmpt and its dependents (including webkit-gtk) from source.

We should instead default to building this with pulse support to be more in line with other desktop-oriented packages in nixpkgs that tend to build with support for Pulse when building for linux.

For example, this is how `libao` is packaged+built.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138345
base-commit: 1cf01b5215032228c9a3c7860adde5ee0e0cc160
