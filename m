From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.django_4: fix sandboxed test failure
Date: Fri, 19 Aug 2022 05:30:58 +0000
Message-ID: <187388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187388
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A test failure is encountered when installing Django 4 plugins in a sandboxed environment on Darwin:
```
nix-repl> pkgs = import ./. { system = "x86_64-darwin"; overlays = [ (final: prev: { python310 = prev.python310.override (old: { packageOverrides = (pfinal: pprev: { django = pprev.django_4; }); }); })];}

nix-repl> :b pkgs.python310.pkgs.django-guardian
error: builder for '/nix/store/p2klj56jhzpd42vhv7xav0p45w5qi6c3-python3.10-django-guardian-2.4.0.drv' failed with exit code 1;
       last 10 log lines:
       >     self._setup(name)
       >   File "/nix/store/hk0w4m0lpm2wcvrw6b8rllnaw73hcqws-python3.10-Django-4.1/lib/python3.10/site-packages/django/conf/__init__.py", line 79, in _setup
       >     self._wrapped = Settings(settings_module)
       >   File "/nix/store/hk0w4m0lpm2wcvrw6b8rllnaw73hcqws-python3.10-Django-4.1/lib/python3.10/site-packages/django/conf/__init__.py", line 232, in __init__
       >     if zoneinfo_root.exists() and not zone_info_file.exists():
       >   File "/nix/store/8b68yhhj335ajv25iqc2cdmp78csdlcv-python3-3.10.6/lib/python3.10/pathlib.py", line 1290, in exists
       >     self.stat()
       >   File "/nix/store/8b68yhhj335ajv25iqc2cdmp78csdlcv-python3-3.10.6/lib/python3.10/pathlib.py", line 1097, in stat
       >     return self._accessor.stat(self, follow_symlinks=follow_symlinks)
       > PermissionError: [Errno 1] Operation not permitted: '/usr/share/zoneinfo'
       For full logs, run 'nix log /nix/store/p2klj56jhzpd42vhv7xav0p45w5qi6c3-python3.10-django-guardian-2.4.0.drv'.
```
This PR is meant to address the issue.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187388
base-commit: e9ce9a2b73e93a66d7dddacc0004a37ffe926815
