From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vips: Add optional dependencies; update to python3
Date: Sun, 22 Aug 2021 15:19:45 +0000
Message-ID: <135308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135308
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This goes on top of https://github.com/NixOS/nixpkgs/pull/135130

I was testing https://github.com/NixOS/nixpkgs/pull/135130 (using nip2, with the commit from https://github.com/NixOS/nixpkgs/pull/135309) and the bundled example I happened to try out rendered text, so it had pangocairo as a dependency, which vips didn't have. So I went through the optional dependencies of vips and added a bunch.

The new optional dependencies increase closure size from 388.92 MiB to 414.0 MiB, a negligible change. I didn't think there was any reason to add `withLibjpeg ? true` flags (or `enableLibjpeg`).

The optional dependencies are sorted in the order of https://github.com/libvips/libvips/blob/master/README.md and I have used `nix log` on the build to check they are all picked up in configure.

The python3 support was in for ages (libvips/libvips#202), the remaining python3 support in tools/vipsprofile landed in libvips/libvips#1262 so I upgraded it to python3. I wasn't sure if I should use a specific version, or just leave it as python3.

###### Things done

Note, for testing the binary I tested it using nip2, see PR https://github.com/NixOS/nixpkgs/pull/135309.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) They all executed fine, beyond that I didn't know how to use them, though as noted I used nip2 (see https://github.com/NixOS/nixpkgs/pull/135309) to test it.
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135308
base-commit: 1f63c03afaffd7a261c4fc3d7361e956ecdde8b4
