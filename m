From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.opencv4: fix installation metadata
Date: Mon, 03 Jan 2022 18:51:39 +0000
Message-ID: <153373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153373
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Also install the installation metadata and other python files, so other modules can correctly import the module.

before:
```
$ tree -L 4 $(nix-build '<nixpkgs>' -A python3Packages.opencv4)/lib/python3.9
/nix/store/dfylw3ppidn6gpbxrkjhmpsazk7cdzdj-opencv-4.5.4/lib/python3.9
└── site-packages
    └── cv2.cpython-39-x86_64-linux-gnu.so

1 directory, 1 file
```
after:
```
$ tree -L 4 $(nix-build ./. -A python3Packages.opencv4)/lib/python3.9
/nix/store/mcpyj0c16xq4kz22hzh34m8zadzs9b6n-opencv-4.5.4/lib/python3.9
└── site-packages
    ├── cv2
    │   ├── __init__.py
    │   ├── load_config_py2.py
    │   ├── load_config_py3.py
    │   └── __pycache__
    │       ├── __init__.cpython-39.pyc
    │       ├── load_config_py2.cpython-39.pyc
    │       └── load_config_py3.cpython-39.pyc
    ├── cv2.cpython-39-x86_64-linux-gnu.so
    └── opencv-4.5.4.dist-info
        ├── direct_url.json
        ├── INSTALLER
        ├── METADATA
        ├── RECORD
        ├── REQUESTED
        ├── top_level.txt
        └── WHEEL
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153373
base-commit: 849ed848abdafb131ec21890071b79f508b5f357
