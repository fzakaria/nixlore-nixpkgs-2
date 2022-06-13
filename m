From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Mon, 13 Jun 2022 23:00:31 +0000
Message-ID: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR does a couple things:

* All gnat builds now use the gnatboot package instead of a previous gnat version.
* The "gnat" package has been changed to reference "gnat12".
* The gnatboot package now uses prebuilt binaries provided by the [Alire project](https://github.com/alire-project/gnat-fsf-builds).

Notes:

1. GNAT 6 and 9 do not build successfully. Build failures will continue to occur; this should, however, be resolvable if someone really needs these old versions.
2. As of now, the gnatboot package uses x86-64-specific binaries. No other architectures are supported. Cross-compilation is possible, but will need to be bootstrapped from an x86-64 system.
3. The aforementioned repository does contain cross-compilers for other architectures; however, these are x86-64-specific, so it seemed redundant to include them, as we can simply reproduce them in nixpkgs automatically.

Suggestions:

Due to the continuing build failures with GCC versions before 10.x.x, I suggest that we simply remove GCC versions older than 10.x.x. In particular, removal of GNAT 6 and 9 is strongly encouraged, as it is very unlikely that anyone
will actually need to use these very old versions of Gnat.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177579
base-commit: 5f2eb57725ce3781e01046ed26ad922d13900402
