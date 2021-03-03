From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin: introduce darwinArch, apply in {cc,bintools}-wrappers
Date: Wed, 03 Mar 2021 00:44:17 +0000
Message-ID: <114817.c789334691@nixpkgs.nixlore.dev>
In-Reply-To: <114817@nixpkgs.nixlore.dev>
References: <114817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114817#issuecomment-789334691
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it broke stdenv on `x86_64-darwin`:
```
clang-7: error: cannot use 'cpp-output' output with multiple -arch options
mig: fatal: "<no name yet>", line -1: no SubSystem declaration
make[2]: *** [Makefile:754: kcmrpc.h] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libkrb5-1.18.drv-0/krb5-1.18/src/lib/krb5/ccache'
make[1]: *** [Makefile:1154: all-recurse] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libkrb5-1.18.drv-0/krb5-1.18/src/lib/krb5'
make: *** [Makefile:1004: all-recurse] Error 1
builder for '/nix/store/hawwz9cvywyqsn3180cl3afnpf7k47y0-libkrb5-1.18.drv' failed with exit code 2
building '/nix/store/y269ail4wsxszqgszhx00nsph44gsyhw-binutils-2.35.1.drv'...
cannot build derivation '/nix/store/fgxnwij7bnq1iw4c581ndaiyxd3d5a38-bootstrap-stage2-stdenv-darwin.drv': 1 dependencies couldn't be built
```
