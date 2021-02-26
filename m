From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linbox: fatal error: CL/cl.h: No such file or directory
Date: Fri, 26 Feb 2021 15:19:29 +0000
Message-ID: <114471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114471
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building `linbox` with `withSage = true` fails with the following error:
```
In file included from ../../linbox/matrix/matrix-domain.h:73,
                 from ../../linbox/matrix/transpose-matrix.h:47,
                 from ../../linbox/matrix/matrixdomain/matrix-domain.inl:33,
                 from ../../linbox/matrix/matrixdomain/matrix-domain.h:1233,
                 from ../../linbox/matrix/densematrix/blas-matrix.h:55,
                 from ../../linbox/matrix/dense-matrix.h:79,
                 from ../../linbox/solutions/methods.h:26,
                 from ../../linbox/algorithms/rational-solver.h:41,
                 from ../../linbox/algorithms/diophantine-solver.h:29,
                 from diophantine-solver.C:26:
../../linbox/matrix/matrixdomain/opencl-domain.h:43:10: fatal error: CL/cl.h: No such file or directory
   43 | #include <CL/cl.h>
      |          ^~~~~~~~~
compilation terminated.
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -E 'with (import ./. {}); pkgs.linbox.override { withSage = true; }'`

**Expected behavior**
It succeeds to build.

**Notify maintainers**

@timokau, @7c6f434c and @omasanori

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.11.1.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(ogino): `"nixpkgs-21.05pre272691.04ac9dcd311"`
 - nixpkgs: `/home/ogino/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - linbox
  - sage
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114471
