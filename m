From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux-pine64: init
Date: Fri, 20 May 2022 23:24:57 +0000
Message-ID: <173819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173819
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Introduce https://gitlab.com/pine64-org/linux, which is a kernel maintained by a cross-distro project intended to mainline support for PinePhone Pro.

Typically mobile device-specific packages such as Linux kernels would go in Mobile NixOS, as I typically do: https://github.com/NixOS/mobile-nixos/pulls/tomfitzhenry.

However, Mobile NixOS has its own stage-1 and is opinionated on how generations should work, in a way that reduces uniformity between my systems.

Fortunately, samueldr's https://tow-boot.org/ has made "ARM booting boring", and so this allows people to use their preferred distro as-is.

This PR will allow PinePhone Pro users to benefit from recent improvement to NixOS boot/installation such as: systemd initrd, Calamares (https://github.com/NixOS/mobile-nixos/issues/474), installation docs, amongst other things.

I've been using this on my PinePhone Pro for >1 month.

What about PinePhone users? https://gitlab.com/pine64-org/linux only supports PinePhone Pro, not PinePhone. For PinePhone support, interested users would have to use its canonical kernel https://github.com/megous/linux/tree/orange-pi-5.17, but I'm not aware of cross-distro efforts to mainline that.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173819
base-commit: 98bcd08cb1778d103bac1149621b3568014aadbd
