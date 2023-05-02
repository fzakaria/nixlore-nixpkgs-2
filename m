From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.django-cryptography: include missing source files
Date: Tue, 02 May 2023 17:32:10 +0000
Message-ID: <229505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229505
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Some source files are missing from the package. This change ensures they are included.

Before:
```
$ find result/lib/python3.10/site-packages/django_cryptography | grep -v pycache
result/lib/python3.10/site-packages/django_cryptography
result/lib/python3.10/site-packages/django_cryptography/fields.py
result/lib/python3.10/site-packages/django_cryptography/conf.py
result/lib/python3.10/site-packages/django_cryptography/__init__.py
```

After:
```
$ find result/lib/python3.10/site-packages/django_cryptography | grep -v pycache
result/lib/python3.10/site-packages/django_cryptography
result/lib/python3.10/site-packages/django_cryptography/core
result/lib/python3.10/site-packages/django_cryptography/core/signing.py
result/lib/python3.10/site-packages/django_cryptography/core/__init__.py
result/lib/python3.10/site-packages/django_cryptography/fields.py
result/lib/python3.10/site-packages/django_cryptography/conf.py
result/lib/python3.10/site-packages/django_cryptography/__init__.py
result/lib/python3.10/site-packages/django_cryptography/utils
result/lib/python3.10/site-packages/django_cryptography/utils/__init__.py
result/lib/python3.10/site-packages/django_cryptography/utils/crypto.py
```

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229505
base-commit: 12ba1a5f90b16acdca741ac82d8204b3ec8c2aaf
