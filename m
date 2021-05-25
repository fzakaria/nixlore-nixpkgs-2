From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Tue, 25 May 2021 12:14:28 +0000
Message-ID: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On Nixpkgs master, commit `15a47327337` (and `nixpkgs-unstable`), the follow command produces an error:
```
$ export NIXPKGS_ALLOW_UNFREE=1; nix shell --impure -f . mac
error: builder for '/nix/store/8y5685m7r901kdyfdivxdr6nnhan0fzb-mac-4.11-u4-b5-s7.drv' failed with exit code 126;
       last 10 log lines:
       > patching file src/MACLib/Prepare.cpp
       > patching file src/MACLib/UnBitArray.cpp
       > patching file src/Shared/CircleBuffer.cpp
       > patching file src/Shared/NoWindows.h
       > applying patch /nix/store/fpyrd8xr0yqgmg806nqpy9hz3mvjsmh8-mac-4.11.4.5.7-output.patch
       > patching file src/Console/Console.cpp
       > configuring
       > fixing libtool script ./ltmain.sh
       > configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/9axlw6x1p1p9547w9yzlvmz9ywrlkhvw-mac-4.11-u4-b5-s7
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/8y5685m7r901kdyfdivxdr6nnhan0fzb-mac-4.11-u4-b5-s7.drv'.
```

**Additional context**
I can build the package using
```
$ export NIXPKGS_ALLOW_UNFREE=1; nix develop --impure -f . mac
```

I think the problem arises because the shebang of the `./configure` script is broken? I quote:
```
$ head -n 1 ./configure
#! /bin/sh
```

Please notice the space.
Maintainers: @jfrankenau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124372
