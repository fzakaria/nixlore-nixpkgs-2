From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia_x11: 495.44 -> 510.60.02
Date: Mon, 04 Apr 2022 14:18:22 +0000
Message-ID: <167188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167188
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

Bump the driver version to the latest stable version to fix incompatibility with Linux 5.17.1.

I realize 22.05 is right around the corner, but I'd very much like to update my systems over the next 8 weeks, especially considering the recent zlib vulnerability.

Note that this steps through [510.47.03](https://www.nvidia.com/Download/driverResults.aspx/186156/en-us), which does raise the minimum kernel version (though we don't have kernels as old as 2.x anyway), and also removes some features (which had already been deprecated and unsupported). Subsequent releases, including [510.60.02](https://www.nvidia.com/Download/driverResults.aspx/187162/en-us) itself were bug-fix releases and should be updated to if we update at all.

I'm not sure if this counts as a breaking change as a result, however currently the driver is completely incompatible with `linuxPackages_latest`, so this may comply with the package update requirements anyway. If it's more appropriate to localize the update to 5.17.1 somehow, I'd be happy to do that instead, but I don't think the kernel packaging mechanisms currently support that?

###### Things done

I have also tested against both 5.17.1 and 5.10 (latest and default, respectively), including boot and running some games via proton, but this doesn't cover any of the more enterprise use cases a la cuda.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
  - I *think*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167188
base-commit: fcc07c40a30567772b349d163a32e10324c02aaa
