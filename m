From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: refactor pam_mount unmounting fix
Date: Fri, 22 Jul 2022 02:42:22 +0000
Message-ID: <182413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182413
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

In #167215 I have added the line
```
session [success=1 default=ignore] ${pkgs.pam}/lib/security/pam_succeed_if.so service = systemd-user quiet
```
to the `pam_mount` service configuration of `PAM` to prevent `pam_mount` being called multiple times during login, which has prevented `pam_mount` from unmounting the volumes after logout. For more information about this fix please read my description in #167215.

Anyway: what this line does is that it makes sure that `pam_mount` is **not** called if the current `PAM` service is `systemd-user`.

However, in #167215 I thought that this line causes `pam_mount` to be called **only** if the current `PAM` service is `systemd-user`. You can see that this is not the case by for example the fact that with enabled debugging of `pam_mount` and an SSH login, debug output still comes from `sshd` after this fix and no longer from `systemd-user`. But anyway: the goal was achieved with this fix and `pam_mount` is only called once in each login.

Now, if `pam_mount` is enabled, there is an extra line in each `PAM` service, which causes the following `pam_mount` line not to be loaded if the current `PAM` service is `systemd-user`.

In this pull request I now remove this check from each service and simply disable `pam_mount` always for `systemd-user`.

I have tested it and `pam_mount` still works perfectly.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182413
base-commit: 9a56cdb0c9519dee20f0c9e7572efd45df7c631e
