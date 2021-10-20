From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 20 Oct 2021 05:30:59 +0000
Message-ID: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I made a list of all packages listing `cffi` incorrectly (as described here: https://github.com/NixOS/nixpkgs/pull/135447) and went through all of them manually to fix it. It worked for maybe 1/10th of the packages, while I was working I removed the ones from the list that built and added comments to the ones that didn't:
```
All tests were run with nix build nixpkgs#pkgsCross.raspberryPi.*

~~Sometimes packages will cross compile, even though when I try to cross compile one of their dependencies it fails... No idea what's going on there - probably some python weirdness~~


# rust boostrap, don't want to lol
pkgs/tools/security/sequoia/default.nix
# cc command not found
pkgs/development/python-modules/angr/default.nix
# the cffi error, after fixing that: wrong ELF class: ELFCLASS32 when loading a library
pkgs/development/python-modules/augeas/default.nix
# issue doesn't go away
pkgs/development/python-modules/autobahn/default.nix
# wrong ELF class: ELFCLASS32
pkgs/development/python-modules/bedup/default.nix
# cc not found
pkgs/development/python-modules/cle/default.nix
# idk what the derivation name is
pkgs/development/python-modules/cld2-cffi/default.nix
# doesn't work
pkgs/development/python-modules/deltachat/default.nix
# doesn't work
pkgs/development/python-modules/etesync/default.nix
# /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/librt.so: file not recognized: file format not recognized
pkgs/development/python-modules/google-crc32c/default.nix
# unsupported
pkgs/development/python-modules/jupyter_server/default.nix
# cffi issue is fixed, but other issue: checking for a version of Python >= '2.1.0'... ./configure: line 12491: /nix/store/.../bin/python: cannot execute binary file: Exec format
pkgs/development/python-modules/keyrings-cryptfile/default.nix
# unsupported
pkgs/development/python-modules/notebook/default.nix
# Please install the program "msgfmt" in advance.
pkgs/development/python-modules/notmuch/2.nix
# /nix/store/9qsrf2ddrd1s3myyk89w94wcyw0w3idq-postgresql-13.4-lib/lib/libpq.so: file not recognized: file format not recognized
pkgs/development/python-modules/psycopg2/default.nix
# doesn't work
pkgs/development/python-modules/pyspice/default.nix
# unsupported
pkgs/development/python-modules/pyspotify/default.nix
# not even gonna try
pkgs/development/python-modules/pytorch/default.nix
# cc no such file or directory
pkgs/development/python-modules/pyvex/default.nix
# idk billion deps and some pkg-config error
pkgs/development/python-modules/pyvips/default.nix
# can't find ar
pkgs/development/python-modules/rtmixer/default.nix
# unsupported
pkgs/development/python-modules/rpy2/default.nix
# ERROR: Could not find a version that satisfies the requirement pytest-runner (from versions: none)
pkgs/development/python-modules/weasyprint/default.nix
# stdenv-linux/setup: /nix/store/h6g8yf6p2rc36hcvshkdh23xxpc5c4kv-python3-armv6l-unknown-linux-gnueabihf-3.9.6/bin/python3.9: cannot execute binary file: Exec format error
pkgs/development/python-modules/xattr/default.nix
# stdenv-linux/setup: /nix/store/h6g8yf6p2rc36hcvshkdh23xxpc5c4kv-python3-armv6l-unknown-linux-gnueabihf-3.9.6/bin/python3.9: cannot execute binary file: Exec format error
pkgs/development/python-modules/pymunk/default.nix
# ./autogen.sh: line 29: libtoolize: not found
pkgs/development/python-modules/ocrmypdf/default.nix
# configure: error: in `/build/source':
# configure: error: cannot run test program while cross compiling
pkgs/development/python-modules/kaldi-active-grammar/default.nix
# wrong ELF class: ELFCLASS32 when loading a lib
pkgs/development/python-modules/ssdeep/default.nix
# can't find ar
pkgs/development/python-modules/sounddevice/default.nix
# line 3: syntax error near unexpected token `lambda'
pkgs/development/python-modules/snowflake-connector-python/default.nix
# no c compiler found
pkgs/development/python-modules/secp256k1/default.nix
#   line 1: syntax error: unexpected word (expecting ")")
pkgs/development/python-modules/pyopencl/default.nix
#/nix/store/9qsrf2ddrd1s3myyk89w94wcyw0w3idq-postgresql-13.4-lib/lib/libpq.so: file not recognized: file format not recognized
#collect2: error: ld returned 1 exit status
#Traceback (most recent call last):
#  File "/build/source/psycopg2cffi/_impl/libpq.py", line 2, in <module>
#    from psycopg2cffi._impl._libpq import ffi, lib as libpq
#ModuleNotFoundError: No module named 'psycopg2cffi._impl._libpq'
pkgs/development/python-modules/psycopg2cffi/default.nix
# some syntax error
pkgs/development/python-modules/islpy/default.nix
# no thing found setuptools
pkgs/development/python-modules/httpx/default.nix
# some syntax error
pkgs/development/python-modules/graphite-web/default.nix
# dunno the attribute name
pkgs/development/python-modules/graphite-api/default.nix
# unsupported
pkgs/development/python-modules/bwapy/default.nix
# unsupported
pkgs/development/interpreters/python/pypy/default.nix
# 2gb of deps, don't feel like testing
pkgs/applications/networking/irc/hexchat/default.nix
# An exe_wrapper is needed but was not found. Please define one in cross file and check the command and/or add it to PATH.
pkgs/applications/networking/mailreaders/notmuch/default.nix
```
~~One thing to notice is that it seems like some packages are cross-compiling, while some of their dependencies - when I cross compile them separately don't... I don't know enough python to know if this is a bug and should be a huge alarm signal or is just expected~~
~~Maybe someone else could shed some light onto this?~~
"Fixed" with https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-948045461

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142301
base-commit: 87fec0b9281e47993d87b020d2eb44bc34e99617
