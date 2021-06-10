From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhcp: Update config.guess in bundled BIND source tree
Date: Thu, 10 Jun 2021 02:17:24 +0000
Message-ID: <126434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126434
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The ISC DHCP source contains a tarball of BIND 9.11.14 which the Makefile will untar and build. The autoconf config files in the tarball (config.guess, config.sub) are outdated, preventing compilation on newer platforms (riscv64).

There is an option to use our own libbind (`--with-libbind`), but the API has changed and the version we are shipping is no longer compatible (I've tried). Resistance is futile - Just accept the ancient tarball of BIND that is also sitting [right in their git repo](https://gitlab.isc.org/isc-projects/dhcp/-/tree/master/bind) :vomiting_face: I never knew this was a thing, and now I can't unsee it.

Tested to build on riscv64 and x86-64.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126434
base-commit: 31d821c9690b221272800695c8b0ef716cedc0a0
