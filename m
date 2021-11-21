From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fuloongminipc cross stdenv fails to build
Date: Sun, 21 Nov 2021 08:35:48 +0000
Message-ID: <146842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146842
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://hydra.nixos.org/build/109284492, `pkgsCross.fuloongminipc.buildPackages.gccCrossStageStatic.cc` has failed during the gcc testsuite build with:
```
cc1: error: no include path in which to search for stdc-predef.h
```

The regression bisected to the gcc 8 ->  9 bump (more specifically, https://github.com/gcc-mirror/gcc/commit/8ae8bad7e558ce916c52e91a4e1879557f287bbc)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gcc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146842
