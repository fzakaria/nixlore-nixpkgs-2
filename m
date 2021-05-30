From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sun, 30 May 2021 17:24:02 +0000
Message-ID: <116274.c851033174@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-851033174
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of commit 9f7ec2f, the GNU coreutils tests fail

```ShellSession
============================================================================
Testsuite summary for GNU coreutils 8.32
============================================================================
# TOTAL: 621
# PASS:  464
# SKIP:  154
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0
============================================================================
See ./tests/test-suite.log
Please report to bug-coreutils@gnu.org
============================================================================
make[4]: *** [Makefile:13025: tests/test-suite.log] Error 1
make[4]: Leaving directory '/build/coreutils-8.32'
make[3]: *** [Makefile:13133: check-TESTS] Error 2
make[3]: Leaving directory '/build/coreutils-8.32'
make[2]: *** [Makefile:13388: check-am] Error 2
make[2]: Leaving directory '/build/coreutils-8.32'
make[1]: *** [Makefile:12910: check-recursive] Error 1
make[1]: Leaving directory '/build/coreutils-8.32'
make: *** [Makefile:13390: check] Error 2
error: builder for '/nix/store/7hnyxw3cawyzjydsgpf7xzgf0frpx0bc-coreutils-8.32.drv' failed with exit code 2;
       last 10 log lines:
       > ============================================================================
       > make[4]: *** [Makefile:13025: tests/test-suite.log] Error 1
       > make[4]: Leaving directory '/build/coreutils-8.32'
       > make[3]: *** [Makefile:13133: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/coreutils-8.32'
       > make[2]: *** [Makefile:13388: check-am] Error 2
       > make[2]: Leaving directory '/build/coreutils-8.32'
       > make[1]: *** [Makefile:12910: check-recursive] Error 1
       > make[1]: Leaving directory '/build/coreutils-8.32'
       > make: *** [Makefile:13390: check] Error 2
       For full logs, run 'nix log /nix/store/7hnyxw3cawyzjydsgpf7xzgf0frpx0bc-coreutils-8.32.drv'.
error: 1 dependencies of derivation '/nix/store/4hi802ym3nwf9647014wnia6rscpznbz-binutils-wrapper-2.35.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wml3fa6h80k5zcf0zrsxwc1p4jhni0kd-binutils-wrapper-2.35.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ll4hvzzp2lhz1h03adkinmnpf9fbv76h-bootstrap-stage2-gcc-wrapper-.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rbr0ryirz285g3vpzlvvy7rz52g2p8ij-bootstrap-stage3-gcc-wrapper-.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5fmm2i4ghb8ddik99j8xw8yp6lslzqln-bootstrap-stage4-gcc-wrapper-10.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vnfpd5hmb4m2hyslpf6154qd42fjvf4i-gcc-10.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r97mbg5xwqq7fzk6lj37zbq1py9zvx41-bash-4.4-p23.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7qad48zywflplblky0az6k573pl6rhd5-bootstrap-stage4-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pdqnh3vbw7g0gsg3jd625bb9m3vh29pa-gcc-wrapper-10.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c2qa84blnz3hxd79220vmdpyyyikcfc3-perl-5.32.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qrhngi9kn2alvsn9nv3jbqk4a09bpxwz-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y362hs799alxcs38kmmwzx9aji6zl09n-ed-1.17.drv' failed to build
```
