From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sosreport: 4.3 -> 4.4
Date: Thu, 08 Dec 2022 13:49:42 +0000
Message-ID: <205134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205134
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Release notes: https://github.com/sosreport/sos/releases/tag/4.4

`sudo sos report` 4.3 didn't work for me, with:
```
Traceback (most recent call last):
  File "/nix/store/ylhmxwzggdcx36ypf8a3plfb0dx3zngp-python3.10-sosreport-4.3/bin/.sos-wrapped", line 23, in <module>
    sos.execute()
  File "/nix/store/ylhmxwzggdcx36ypf8a3plfb0dx3zngp-python3.10-sosreport-4.3/lib/python3.10/site-packages/sos/__init__.py", line 188, in execute
    self._component.execute()
  File "/nix/store/ylhmxwzggdcx36ypf8a3plfb0dx3zngp-python3.10-sosreport-4.3/lib/python3.10/site-packages/sos/report/__init__.py", line 1587, in execute
    self.batch()
  File "/nix/store/ylhmxwzggdcx36ypf8a3plfb0dx3zngp-python3.10-sosreport-4.3/lib/python3.10/site-packages/sos/report/__init__.py", line 1002, in batch
    msg = self.policy.get_msg()
  File "/nix/store/ylhmxwzggdcx36ypf8a3plfb0dx3zngp-python3.10-sosreport-4.3/lib/python3.10/site-packages/sos/policies/__init__.py", line 608, in get_msg
    return self.msg % {'distro': self.system}
KeyError: 'vendor'
```
4.4 doesn't seem to have this issue.

I'm wondering if it would be nice to have a `sosreportFull` package, which would bring some of the used tools to sos' `$PATH`, since NixOS systems usually don't have a lot of system tools installed globally.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205134
base-commit: 51da41321776c59c5915c8c835efe0738a4fe1f2
