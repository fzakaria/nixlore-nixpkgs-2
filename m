From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Sat, 01 Jan 2022 18:20:23 +0000
Message-ID: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Follow up on #100519 where a best effort approach was done to make Sync work since it could not be tested.  This PR finishes support for AMD APU + NVIDIA Prime Sync. @Baughn you might be interesting in reviewing this PR

This PR primarily fixes a bug encountered when using an NVIDIA GPU + AMD APU where radeon GL shared libraries are missing from `/run/opengl-driver/lib/dri/` (specially it appears everything in mesa is missing but I didn't look too closely).  I believe that this didn't affect the NVIDIA+Intel setup because intel-media-driver is still present.

This bug is triggered if the user tries to use sync mode (`hardware.nvidia.prime.sync.enable = true;`).  Or if the user just tries to load the driver so without sync or offloading enabled (`services.xserver.videoDrivers = [ "nvidia" ];`) 

Tested on a Razor Blade 14 2021.

In my opinion this should be backported to 21.10 since it is really a bug fix, doesn't implement new functionality, and should not break any already working setups.

Unrelated but I intend to add support for reverse prime as well at a later time.  If I were to rewrite some of the nvidia module so that specifying nvidiaBusId, intelBusId, and amdgpuBusId is unnecessary would that be considered useful/good to others?  It appears that Xorg config has a way to configure without requiring the busIDs.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153091
base-commit: da333c9c8202af773365c08ab10c4f2fd0e99a9e
