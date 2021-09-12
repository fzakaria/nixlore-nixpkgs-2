From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnuplot: Allow compiling with libcaca
Date: Sun, 12 Sep 2021 12:49:14 +0000
Message-ID: <137523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137523
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to use the experimental caca terminal. It was added in [Gnuplot 5.0](https://github.com/gnuplot/gnuplot/blob/4c562a91ced26bb987d1cd61ac5172ed0c9ec979/NEWS#L262) and some fixes were made in [Gnuplot 5.4](https://github.com/gnuplot/gnuplot/blob/4c562a91ced26bb987d1cd61ac5172ed0c9ec979/NEWS#L74).

If withCaca is disabled, we don't add `--without-caca` to the configure flags to avoid unnecessary recompilation of 300+ packages for people using the default configuration. This is OK as `--without-caca` is the default - see the relevant part of the [configure.ac](https://github.com/gnuplot/gnuplot/blob/1aee37d67f28f8cecd81a587289679b965fd4620/configure.ac#L665).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137523
base-commit: b432b2f33766b2322b9ee84ccda675bbd60088a9
