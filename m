From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped, gcc, gdb: force targetPrefix if cross compiling
Date: Fri, 16 Apr 2021 15:00:46 +0000
Message-ID: <119625.c821238679@nixpkgs.nixlore.dev>
In-Reply-To: <119625@nixpkgs.nixlore.dev>
References: <119625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119625#issuecomment-821238679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is the new failure when building `pkgsCross.gnu64.hello` on x86_64-linux:

```
*** This configuration is not supported in the following subdirectories:
     gnattools gotools target-libada target-libhsail-rt target-libphobos target-libbacktrace target-libgfortran target-libgo target-libffi target-libobjc target-liboffloadmic
    (Any other directories should still work fine.)
*** --with-headers is only supported when cross compiling
builder for '/nix/store/jn1jnbb6wabgxhiafdbwbk809gag1nv3-x86_64-unknown-linux-gnu-stage-final-gcc-10.2.0.drv' failed with exit code 1
error: build of '/nix/store/jn1jnbb6wabgxhiafdbwbk809gag1nv3-x86_64-unknown-linux-gnu-stage-final-gcc-10.2.0.drv' on 'ssh://edwin' failed: builder for '/nix/store/jn1jnbb6wabgxhiafdbwbk809gag1nv3-x86_64-unknown-linux-gnu-stage-final-gcc-10.2.0.drv' failed with exit code 1
builder for '/nix/store/jn1jnbb6wabgxhiafdbwbk809gag1nv3-x86_64-unknown-linux-gnu-stage-final-gcc-10.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/ri3gpxdij4pm5x6cljzkxa9qrdawxqdz-x86_64-unknown-linux-gnu-stage-final-gcc-wrapper-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d2dyi5c0zqbaifz4r81sc9az78nmsk9p-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7c8l5ikhlwkhlysf0j1byrwkj4h1s3w4-hello-2.10-x86_64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7c8l5ikhlwkhlysf0j1byrwkj4h1s3w4-hello-2.10-x86_64-unknown-linux-gnu.drv' failed
```
