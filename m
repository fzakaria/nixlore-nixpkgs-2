From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] borgmatic: fix timer wantedBy
Date: Mon, 17 Apr 2023 15:21:26 +0000
Message-ID: <226663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226663
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Today I just noticed my Borgmatic backup on VPS is not running every day,

Currently, the timer is shipped by upstream https://github.com/borgmatic-collective/borgmatic/blob/1.7.9/sample/systemd/borgmatic.timer

This issue should related to #81138

Without this PR, the timer is still not active after `services.borgmatic.enable = true;`

See `systemctl status borgmatic.timer`
```
○ borgmatic.timer - Run borgmatic backup
     Loaded: loaded (/etc/systemd/system/borgmatic.timer; linked; preset: enabled)
     Active: inactive (dead)
    Trigger: n/a
   Triggers: ● borgmatic.service
```
With this PR, the timer is running as expected.
```
● borgmatic.timer - Run borgmatic backup
     Loaded: loaded (/etc/systemd/system/borgmatic.timer; enabled; preset: enabled)
    Drop-In: /nix/store/si6z7h67yp213h9wmg16f4xwnzrjn76q-system-units/borgmatic.timer.d
             └─overrides.conf
     Active: active (waiting) since Mon 2023-04-17 15:01:03 CST; 8h ago
      Until: Mon 2023-04-17 15:01:03 CST; 8h ago
    Trigger: Tue 2023-04-18 01:09:39 CST; 1h 52min left
   Triggers: ● borgmatic.service
```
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226663
base-commit: c28ad0ad919b97d92754a9eb2e8a47cab7e6108b
