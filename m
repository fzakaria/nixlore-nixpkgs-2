From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-pycairo fails to build
Date: Sun, 11 Apr 2021 18:11:48 +0000
Message-ID: <119174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119174
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

> ERROR: Problem encountered: Requires Python >= 3.6

```
[davidak@gaming:~/code/nixpkgs]$ nix-build . -A python27Packages.pycairo
these derivations will be built:
  /nix/store/bfj0mbcqf365k85ga0cm80czd8sfkxbg-python2.7-pycairo-1.20.0.drv
building '/nix/store/bfj0mbcqf365k85ga0cm80czd8sfkxbg-python2.7-pycairo-1.20.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/xmlc3aikznshf0ma3zniymi652shyxj0-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_typing.py
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/lib --libexecdir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/libexec         --bindir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/bin --sbindir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/sbin         --includedir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/include         --mandir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/share/man --infodir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/share/info         --localedir=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/fqp19rlhcmp3klv5idnw57sw5svfa7kg-python2.7-pycairo-1.20.0 -Dpython=python
The Meson build system
Version: 0.57.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: pycairo
Project version: 1.20.0
C compiler for the host machine: gcc (gcc 10.2.0 "gcc (GCC) 10.2.0")
C linker for the host machine: gcc ld.bfd 2.35.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program python found: YES (/nix/store/4syfc1kw1a818hsgigvhnb87cp5sssaq-python-2.7.18/bin/python)

meson.build:18:2: ERROR: Problem encountered: Requires Python >= 3.6

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/bfj0mbcqf365k85ga0cm80czd8sfkxbg-python2.7-pycairo-1.20.0.drv' failed with exit code 1
error: build of '/nix/store/bfj0mbcqf365k85ga0cm80czd8sfkxbg-python2.7-pycairo-1.20.0.drv' failed
```

For example gimp still needs it with python 2.7:

```
...
meson.build:18:2: ERROR: Problem encountered: Requires Python >= 3.6

A full log can be found at /build/source/build/meson-logs/meson-log.txt
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/g20i8fpd1191w9z6dgq5s0r106sh6niz-bash-4.4-p23/bin/bash INSTALL=/nix/store/4kypa1n1z2pp56z9r7qim624zak4jwpl-suitesparse-5.9.0 INSTALL_INCLUDE=/nix/store/r7ii46rhdrjf7az5mh6083i6naiykdjq-suitesparse-5.9.0-dev/include JOBS=\$\(NIX_BUILD_CORES\) MY_METIS_LIB=-lmetis library
builder for '/nix/store/bfj0mbcqf365k85ga0cm80czd8sfkxbg-python2.7-pycairo-1.20.0.drv' failed with exit code 1
cannot build derivation '/nix/store/1ddy62vlp2918gra56f8f5srvkjcdc3w-python-2.7.18-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dbyya2hczl0ix5ci9iw8pcj9p0mmh7vk-gimp-2.10.22.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dbyya2hczl0ix5ci9iw8pcj9p0mmh7vk-gimp-2.10.22.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:

see above

**Expected behavior**
no build failure

**Additional context**
I'm building from my https://github.com/NixOS/nixpkgs/issues/119096 branch on top of staging (9e4a925caf5d5649686402b52815503bddadd457).

**Notify maintainers**
it has no maintainer

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre281538.9e377a6ce42 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre281538.9e377a6ce42, nixos-hardware, nixos-unstable-21.05pre281538.9e377a6ce42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119174
