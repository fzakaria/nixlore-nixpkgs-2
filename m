From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtest pkg-config file contains wrong include path
Date: Sat, 17 Oct 2020 14:54:41 +0000
Message-ID: <100834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100834
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `includedir` in `gtest.pc` contains the store path twice:

```
includedir=/nix/store/0kcdjakdp3mfvgvvzls5si34x0rz6z8k-gtest-1.10.0-dev//nix/store/0kcdjakdp3mfvgvvzls5si34x0rz6z8k-gtest-1.10.0-dev/include
```

**To Reproduce**

```
$ cat $(nix-build --expr 'with import (builtins.fetchTarball "https://github.com/nixos/nixpkgs/archive/24c9b05ac53e422f1af81a156f1fd58499eb27fb.tar.gz") {}; gtest.dev')/lib/pkgconfig/gtest.pc
prefix=${pcfiledir}/../..
libdir=${prefix}//nix/store/vbfv5wqhizxlqpsm3p07xjh7fpl371i1-gtest-1.10.0/lib
includedir=/nix/store/0kcdjakdp3mfvgvvzls5si34x0rz6z8k-gtest-1.10.0-dev//nix/store/0kcdjakdp3mfvgvvzls5si34x0rz6z8k-gtest-1.10.0-dev/include

Name: gtest
Description: GoogleTest (without main() function)
Version: 1.10.0
URL: https://github.com/google/googletest
Libs: -L${libdir} -lgtest -lpthread
Cflags: -I${includedir} -DGTEST_HAS_PTHREAD=1 -lpthread
```

**Notify maintainers**

@Zoomulator

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2520.289466dd6a1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100834
