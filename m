From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: 4.2.0 -> 4.3.0; adopt
Date: Thu, 08 Jul 2021 21:02:34 +0000
Message-ID: <129687.c876743614@nixpkgs.nixlore.dev>
In-Reply-To: <129687@nixpkgs.nixlore.dev>
References: <129687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129687#issuecomment-876743614
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmh, this seems to break cross-compilation for libtiff.

build log
```
[ 34%] Linking C shared library libtiff.so
/nix/store/xha8y6kl52riwlbn866ac7np208iysdn-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-ld: skipping incompatible /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libm.so.6 when searching for /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libm.so.6
/nix/store/xha8y6kl52riwlbn866ac7np208iysdn-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-ld: cannot find /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libm.so.6
/nix/store/xha8y6kl52riwlbn866ac7np208iysdn-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-ld: skipping incompatible /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libm.so.6 when searching for /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libm.so.6
/nix/store/xha8y6kl52riwlbn866ac7np208iysdn-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-ld: skipping incompatible /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libmvec.so.1 when searching for /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libmvec.so.1
/nix/store/xha8y6kl52riwlbn866ac7np208iysdn-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-ld: cannot find /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libmvec.so.1
/nix/store/xha8y6kl52riwlbn866ac7np208iysdn-aarch64-unknown-linux-gnu-binutils-2.35.1/bin/aarch64-unknown-linux-gnu-ld: skipping incompatible /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libmvec.so.1 when searching for /nix/store/harm95yj7ag3jrr3chrwyl8kagmplssc-glibc-2.33-45/lib/libmvec.so.1
collect2: error: ld returned 1 exit status
make[2]: *** [libtiff/CMakeFiles/tiff.dir/build.make:723: libtiff/libtiff.so.5.7.0] Error 1
make[1]: *** [CMakeFiles/Makefile2:535: libtiff/CMakeFiles/tiff.dir/all] Error 2
make: *** [Makefile:160: all] Error 2
```
Not sure why that is the case though.

Changelog: http://www.simplesystems.org/libtiff/v4.3.0.html#highlights

(note that I don't want to block on cross-compilation failures, but it's good to keep in mind).

Edit: I think this is an upstream issue, but I'm not 100% sure (yet).
