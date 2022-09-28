From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ should not statically link with the standard C++ library by default
Date: Wed, 28 Sep 2022 20:11:02 +0000
Message-ID: <192665.c1261415008@nixpkgs.nixlore.dev>
In-Reply-To: <192665@nixpkgs.nixlore.dev>
References: <192665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192665#issuecomment-1261415008
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this does seem like an issue with where the native gcc is moving these shared objects. Here is an environment which uses clang to cross compile for 64 bit arm:
```
{ nixpkgs ? <nixpkgs>
, pkgs ? (import nixpkgs {}).pkgsCross.aarch64-multiplatform
}:

( pkgs.mkShell.override { stdenv = pkgs.llvmPackages_latest.stdenv;} )
{}
```
In this environment, we have
```
$ cat cc-ldflags
-L/nix/store/2ywip1q8w21m0rxx7vhdjawy902vqsdf-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/lib/gcc/aarch64-unknown-linux-gnu/9.3.0 
-L/nix/store/b0qsfcpsppz6wkipjh8wzncnnwxyg6ib-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0-lib/aarch64-unknown-linux-gnu/lib  
-L/nix/store/awzsfm1gkh9cwrynjl0z98ydxjhm3kzg-clang-13.0.1-lib/aarch64-unknown-linux-gnu/lib
```
and that second path is populated with the expected shared library files. In this case, that third path is missing and `/nix/store/awzsfm1gkh9cwrynjl0z98ydxjhm3kzg-clang-13.0.1-lib/lib` is filled with `x86-64` files.

This example is kind of contrived, since you probably are going to be using static libs for cross compiling

Also, for this environment, the C++ standard library headers are missing, so it can't compile programs using the C++ standard lib anyway, but that is another issue.
