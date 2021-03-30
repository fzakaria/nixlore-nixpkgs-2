From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport Darwin TBD Fixes to 20.09
Date: Tue, 30 Mar 2021 19:41:29 +0000
Message-ID: <118103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118103
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tip of `nixos-20.09` isn't usable on MacOS Big Sur because it's missing the new TBD-oriented stdenv:

```
$ nix-build -A hello --check
checking outputs of '/nix/store/19nkhsryfvzp66fkl1mf5026xj7gxdqm-hello-2.10.drv'...
unpacking sources
unpacking source archive /nix/store/3x7dwzq014bblazs7kq20p9hyzz0qh8g-hello-2.10.tar.gz
source root is hello-2.10
setting SOURCE_DATE_EPOCH to timestamp 1416139241 of file hello-2.10/ChangeLog
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/180066650sp74bhy3fxl4234z8vdnhnz-hello-2.10
checking for a BSD-compatible install... /nix/store/l5y1dp8cbsjysvzvivrac5jrk2bpdh4s-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/l5y1dp8cbsjysvzvivrac5jrk2bpdh4s-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-hello-2.10.drv-0/hello-2.10':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/19nkhsryfvzp66fkl1mf5026xj7gxdqm-hello-2.10.drv' failed with exit code 77
error: build of '/nix/store/19nkhsryfvzp66fkl1mf5026xj7gxdqm-hello-2.10.drv' failed
```

Is there any interest in backporting the TBD stdenv to the 20.09 branch?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118103
