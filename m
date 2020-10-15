From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfan: fails to build: setoper.h: No such file or directory
Date: Thu, 15 Oct 2020 17:25:32 +0000
Message-ID: <100622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100622
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `/nix/store/9mi04kgd0l886j0jbwr16c7fx2pmf5pf-gfan-0.6.2.drv` fails with the following messages:

```shell
$ nix-build -A gfan
these derivations will be built:
  /nix/store/9mi04kgd0l886j0jbwr16c7fx2pmf5pf-gfan-0.6.2.drv
building '/nix/store/9mi04kgd0l886j0jbwr16c7fx2pmf5pf-gfan-0.6.2.drv'...
unpacking sources
unpacking source archive /nix/store/a343sk3xjzjwf97d6sc70d53qi5hzryk-gfan0.6.2.tar.gz
source root is gfan0.6.2
setting SOURCE_DATE_EPOCH to timestamp 1506606252 of file gfan0.6.2/Makefile
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash CC=cc CXX=c++ cddnoprefix=1
c++ -DGMPRATIONAL -Wuninitialized -fno-omit-frame-pointer -O2     -g       -std=c++0x -g -DNOCDDPREFIX  -c src/polynomialgcd.cpp -o src/polynomialgcd.o
c++ -DGMPRATIONAL -Wuninitialized -fno-omit-frame-pointer -O2     -g       -std=c++0x -g -DNOCDDPREFIX  -c src/lp_cdd.cpp -o src/lp_cdd.o
src/lp_cdd.cpp:4:10: fatal error: setoper.h: No such file or directory
    4 | #include "setoper.h"
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [Makefile:549: src/lp_cdd.o] Error 1
builder for '/nix/store/9mi04kgd0l886j0jbwr16c7fx2pmf5pf-gfan-0.6.2.drv' failed with exit code 2
error: build of '/nix/store/9mi04kgd0l886j0jbwr16c7fx2pmf5pf-gfan-0.6.2.drv' failed
```

Note that `git bisect` points to https://github.com/NixOS/nixpkgs/commit/22212571164eff6af18c5dec90ecf17cdc1387ce which updates `cddlib`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A gfan`

**Expected behavior**
The package is built successfully.

**Notify maintainers**
@7c6f434c (gfan, cddlib), @timokau (cddlib)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70-hardened, NixOS, 20.03.3133.3a10a004bb5 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3133.3a10a004bb5"`
 - channels(omasanori): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - nixpkgs.gfan
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100622
