From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Mon, 12 Sep 2022 10:09:54 +0000
Message-ID: <178442.rc968229339@nixpkgs.nixlore.dev>
In-Reply-To: <178442.rc967853769@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.rc967853769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r968229339
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +    buildFlagsArray+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
> +  '';
> +
> +  installFlags = [
> +    "prefix=${placeholder "out"}"
> +  ];
> +
> +  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;

I tried `pkgsCross.gnu32.fbc` with this change + passing along `CC` to the test makefiles (otherwise they'd use the buildPlatform one) and one of the `log-tests` suite fails:
```
pretest/multi_module_ok.bmk : TEST_MODE=MULTI_MODULE_OK
cpp/call.bmk : TEST_MODE=MULTI_MODULE_OK
cpp/mangle.bmk : TEST_MODE=MULTI_MODULE_OK
cpp/fbcall.bmk : TEST_MODE=MULTI_MODULE_OK
cpp/bop.bmk : TEST_MODE=MULTI_MODULE_OK
cpp/derived.bmk : TEST_MODE=MULTI_MODULE_OK
make[2]: *** [log-tests.mk:259: cpp/derived.log] Error 1
```

`cpp/derived.log`:
```
cpp/derived.bmk : TEST_MODE=MULTI_MODULE_OK
make[3]: Entering directory '/build/source/tests'
/build/source/tests/../bin/fbc -i /build/source/tests/../inc -lang fb -target i686-unknown-linux-gnu -g -w 0  -m cpp/derived-fbc -c cpp/derived-fbc.bas -o cpp/derived-fbc.o
# Pass -m32 to get -m32 or -m64 as required
i686-unknown-linux-gnu-g++ -c -m32 -Wall -Wno-attributes -o cpp/derived-cpp.o cpp/derived-cpp.cpp
/build/source/tests/../bin/fbc -i /build/source/tests/../inc -target i686-unknown-linux-gnu -g cpp/derived-fbc.o cpp/derived-cpp.o -x cpp/derived-fbc
cpp/derived-fbc: error while loading shared libraries: libgcc_s.so.1: cannot open shared object file: No such file or directory
make[3]: *** [bmk-make.mk:137: run_test_ok] Error 1
make[3]: Leaving directory '/build/source/tests'
cpp/derived.bmk : RESULT=FAILED
```

```
↪ file /tmp/nix-build-fbc-i686-unknown-linux-gnu-1.09.0.drv-2/source/tests/cpp/derived-fbc
/tmp/nix-build-fbc-i686-unknown-linux-gnu-1.09.0.drv-2/source/tests/cpp/derived-fbc: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/yc911q1zcwaapdqn60fgzxmxnnh3dykc-glibc-i686-unknown-linux-gnu-2.35-163/lib/ld-linux.so.2, for GNU/Linux 2.6.32, not stripped

↪ nix-shell -p patchelf --run 'patchelf --print-rpath /tmp/nix-build-fbc-i686-unknown-linux-gnu-1.09.0.drv-2/source/tests/cpp/derived-fbc'
/nix/store/b5pm60096f94nh23c5xlph0690338cjj-fbc-i686-unknown-linux-gnu-1.09.0/lib64:/nix/store/b5pm60096f94nh23c5xlph0690338cjj-fbc-i686-unknown-linux-gnu-1.09.0/lib:/nix/store/3dvhlw5kbm3l8j6567l2n4h4db5hqg7k-i686-unknown-linux-gnu-stage-final-gcc-10.4.0-lib/i686-unknown-linux-gnu/lib:/nix/store/6crjr3xsx99fkg0hxcwhyawbrycj8k9j-ncurses-i686-unknown-linux-gnu-6.3-p20220507/lib:/nix/store/yc911q1zcwaapdqn60fgzxmxnnh3dykc-glibc-i686-unknown-linux-gnu-2.35-163/lib

↪ find /nix/store/3dvhlw5kbm3l8j6567l2n4h4db5hqg7k-i686-unknown-linux-gnu-stage-final-gcc-10.4.0-lib/ -name 'libgcc_s.so.1'
/nix/store/3dvhlw5kbm3l8j6567l2n4h4db5hqg7k-i686-unknown-linux-gnu-stage-final-gcc-10.4.0-lib/i686-unknown-linux-gnu/lib/libgcc_s.so.1

↪ strace /tmp/nix-build-fbc-i686-unknown-linux-gnu-1.09.0.drv-2/source/tests/cpp/derived-fbc 2>&1 | grep libgcc
openat(AT_FDCWD, "/nix/store/yc911q1zcwaapdqn60fgzxmxnnh3dykc-glibc-i686-unknown-linux-gnu-2.35-163/lib/libgcc_s.so.1", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yc911q1zcwaapdqn60fgzxmxnnh3dykc-glibc-i686-unknown-linux-gnu-2.35-163/lib/libgcc_s.so.1", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = -1 ENOENT (No such file or directory)
writev(2, [{iov_base="/tmp/nix-build-fbc-i686-unknown-"..., iov_len=83}, {iov_base=": ", iov_len=2}, {iov_base="error while loading shared libra"..., iov_len=36}, {iov_base=": ", iov_len=2}, {iov_base="libgcc_s.so.1", iov_len=13}, {iov_base=": ", iov_len=2}, {iov_base="cannot open shared object file", iov_len=30}, {iov_base=": ", iov_len=2}, {iov_base="No such file or directory", iov_len=25}, {iov_base="\n", iov_len=1}], 10/tmp/nix-build-fbc-i686-unknown-linux-gnu-1.09.0.drv-2/source/tests/cpp/derived-fbc: error while loading shared libraries: libgcc_s.so.1: cannot open shared object file: No such file or directory
```

Not sure what to make of this. `pkgsi686Linux.fbc` itself works though.

```
↪ file /tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-fbc
/tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-fbc: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/n2d7w74v3ixjsfd96b3207nzj6w4rl1f-glibc-2.35-163/lib/ld-linux.so.2, for GNU/Linux 2.6.32, not stripped

↪ nix-shell -p patchelf --run 'patchelf --print-rpath /tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-fbc'
/nix/store/7kg5b400f3g5shkvkb647kwv5m2mnmb1-fbc-1.09.0/lib:/nix/store/dk0f8ffm2zyf4q3gqn035n13znhpdzmk-gcc-10.4.0-lib/lib:/nix/store/dfn02wyp7j76aw3f20mcbmar19siapzw-ncurses-6.3-p20220507/lib:/nix/store/n2d7w74v3ixjsfd96b3207nzj6w4rl1f-glibc-2.35-163/lib

↪ strace /tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-fbc 2>&1 | grep libgcc
openat(AT_FDCWD, "/nix/store/dk0f8ffm2zyf4q3gqn035n13znhpdzmk-gcc-10.4.0-lib/lib/libgcc_s.so.1", O_RDONLY|O_LARGEFILE|O_CLOEXEC) = 3
```
