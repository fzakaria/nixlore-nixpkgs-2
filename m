From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Deprecate global pam options
Date: Wed, 30 Mar 2022 15:06:35 +0000
Message-ID: <166429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166429
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fix #166076.

The following options would be deprecated by this:
- [X] `security.pam.p11.enable` (safe)
- [X] `security.pam.u2f.enable` (safe)
- [X] `security.pam.yubico.enable` (safe)
- [X] `security.pam.usb.enable` (safe)
- [X] `security.pam.enableOTPW` (safe)
- [ ] `services.fprintd.enable`
- [X] `security.pam.oath.enable` (safe)
- [ ] `(security.pam.mount.enable)`

Implications:
- Options marked with `(safe)` can easily be replaced as they only serve as a default value for an option in `security.pam.services.<name>` and add packages to `environment.systemPackages`. The latter is replaced by including the necessary packages if any service uses them.

There are still open questions.
- How should `services.fprintd.enable` be handled. This option can't really be deprecated as it has effects other than just functioning as a default value for PAM services. Changing the default value for `security.pam.services.<name>.fprintAuth` would likely surprise some people and (worst case) log them out of their devices.
- Is `security.pam.mount.enable` relevant in this context? Why would one use this instead of `security.pam.services.login.pamMount`?

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166429
base-commit: fd211d7aaa4210cc9dc9e8e75976dcb5daba5542
