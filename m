From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` build fails on aarch64-darwin
Date: Sat, 25 Dec 2021 08:56:32 +0000
Message-ID: <152056.c1000994561@nixpkgs.nixlore.dev>
In-Reply-To: <152056@nixpkgs.nixlore.dev>
References: <152056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152056#issuecomment-1000994561
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah didn't realize this was a jemalloc failure at first. Sure, here's the result on https://github.com/NixOS/nixpkgs/commit/6bda212f691a94f5b16385a432e86b9e0c98cbf5:
```
❯ nix-build -A jemalloc
error: Package ‘compiler-rt-libc-10.0.1’ in /Users/samuelainsworth/dev/nixpkgs/pkgs/development/compilers/llvm/10/compiler-rt/default.nix:95 is marked as broken, refusing to evaluate.
```
Overriding with `NIXPKGS_ALLOW_BROKEN=1` gives me a more substantial failure:
```
...
[ 87%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clear_cache.c.o
[ 87%] Linking C static library libclang_rt.builtins_arm64_osx.a
[ 87%] Built target clang_rt.builtins_arm64_osx
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/7fxzrv6n5fglzh4wjvcg7xqd7zd43rf1-compiler-rt-libc-10.0.1.drv' failed with exit code 2;
```
Full build log: https://gist.github.com/samuela/6679addeea17f965c00b6bce9392ad7c
