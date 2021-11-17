From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oil: compile from source
Date: Wed, 17 Nov 2021 18:43:26 +0000
Message-ID: <146419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146419
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In order to determine if we can switch the default nixpkgs shell to be oil (or osh), oil (and osh) need to be built from source and not just from a release tarball.

On linux I get the following problems
- After the python build, there are the following warning messages
```
gcc -pthread -shared build/temp.linux-x86_64-2.7/tmp/nix-build-oil-cpython-2.7.13.drv-0/Python-2.7.13/Modu
les/cryptmodule.o -L/nix/store/n3f2dv2kzzl3s79v9w3q0qdi1c8n0z9r-oil-cpython-2.7.13/lib -o build/lib.linux-
x86_64-2.7/crypt.so
*** WARNING: renaming "crypt" since importing it failed: build/lib.linux-x86_64-2.7/crypt.so: undefined sy
mbol: crypt

Python build finished, but the necessary bits to build these modules were not found:
_bsddb             _curses            _curses_panel
_sqlite3           _ssl               _tkinter
bsddb185           bz2                dbm
dl                 gdbm               imageop
nis                readline           sunaudiodev
zlib
To find the necessary bits, look in setup.py in detect_modules() for the module's name.


Failed to build these modules:
crypt
```
- After the preceding warning, the build actually fails with
```
make: *** No rule to make target 'Misc/python-config.in', needed by 'python-config'.  Stop.
```
On darwin, the python build does not even succeed, having a problem with '_CF'. (which is related to corefoundation framework from darwin. I have no idea how to tell the cpython build to find the corefoundation. I checked the NIX_CFLAGS and NIX_LDFLAGS and those include the corefoundation framework headers.

@andychu Here is the explanation of what is happening here. Nix needs to build each dependency of the project separately. As I understand it, there are 3 (re2c, py-yajl, and python-2.7.13). re2c and py-yajl build correctly, however I am getting errors when building python 2.7.13. My understanding is that it needs to be built first.
Looking at the build script in build/prepare.sh it is just calling make. This is what I am doing here. There must be something to do with the python-config.in

Some feedback on the docs: They are good at describing the high level view of what is happening. However, in this case, since those build scripts need to be examined and broken down into their components, the only way is to just read those. Some more detailed explanation would be amazing. (I am happy to try to redact a draft after we have had the introduction call).

@abathur I added you as a reviewer, but it's just in case you see something that is obviously wrong. No stress or obligation here.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146419
base-commit: 4abd9ab0f314784cb4fbc31e69b053845f749923
