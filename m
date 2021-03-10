From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Wed, 10 Mar 2021 08:20:43 +0000
Message-ID: <115601.c795070335@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-795070335
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not know _why_ this works, but it seems like `maturin`'s ability to auto-detect the python version by looking at the `PATH` doesn't work in some cross-compilation circumstances...?

This seems to be a weird interaction with `binfmt-misc` and Rust's `Command` type. Maturin tries to execute execute every Python interpreter from 3.5 to 3.9. If the command could not be found, the interpreter is skipped. However, Rust's `Command` does not seem to work properly with binfmt-misc and qemu user emulation:
```rust
use std::process::Command;

fn main() {
    eprintln!("{:?}", Command::new("foobarbaz").output());
}
```
Native x86_64:
```
$ rustc test.rs
$ file test
test: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
$ ./test 
Err(Os { code: 2, kind: NotFound, message: "No such file or directory" })
```
Which is the expected output, since `foobarbaz` is not a program that is in `PATH`. However, under `aarch64` with qemu user emulation:
```
$ rustc test.rs
$ file test
test: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/081f9rv8l22zhsns0gdw6mgpd5fcdffh-glibc-2.32-37/lib/ld-linux-aarch64.so.1, for GNU/Linux 2.6.32, with debug_info, not stripped
$ ./test 
Ok(Output { status: ExitStatus(ExitStatus(32512)), stdout: "", stderr: "" })
```
So, from the Rust side, it seems that `foobarbaz` can be executed, but then failed with some exit code. `strace` shows that `execvp` attempts an `execve` for all paths, which all fail:
```
$ strace -f -s 100 ./test 2>&1 | grep exec
execve("./test", ["./test"], 0x7ffe2fa82f38 /* 76 vars */) = 0
read(3, "#!/nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/sh\nexec -- /nix/s", 80) = 80
read(255, "#!/nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/sh\nexec -- /nix/store/agn0j0hcv3p8cfd"..., 151) = 151
execve("/nix/store/agn0j0hcv3p8cfdhx4a1ns2a4ww7qmsl-qemu-5.2.0/bin/qemu-aarch64", ["/nix/store/agn0j0hcv3p8cfdhx4a1ns2a4ww7qmsl-qemu-5.2.0/bin/qemu-aarch64", "./test"], 0x5c6008 /* 76 vars */) = 0
[pid 26474] execve("/nix/store/8wbyyhschvbg0r3p6lh6vpvys6zk4ivc-bash-interactive-4.4-p23/bin/foobarbaz", ["foobarbaz"], 0x5640b18f14c0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/zrh1cskgv6kc8bh7hzfii14h2nck33qv-patchelf-0.12/bin/foobarbaz", ["foobarbaz"], 0x5640b18ee400 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/foobarbaz", ["foobarbaz"], 0x5640b18eeab0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/bin/foobarbaz", ["foobarbaz"], 0x5640b18e7c00 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/mbxi7rhg9pj2mfnzr7dk9cd46xdhnrf9-glibc-2.32-37-bin/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/jlyaypckqlapwqpck7jscs6qcdwg9bk3-binutils-wrapper-2.35.1/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/mbxi7rhg9pj2mfnzr7dk9cd46xdhnrf9-glibc-2.32-37-bin/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/swidwg7lgs41rb9n6lrfp7s21qqqp8q6-strace-5.11/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/cnjs5wmgfbzmrzj1ffl2093i7mksi0vq-less-563/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/70qfzyc5hmvssj7d0dqkqhn827xwgmy3-findutils-4.7.0/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/49gllxpk2f3dcyx4q8cgj0w39p10s209-diffutils-3.7/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/n0516fv7vwjbl41nl4q58w9si80ab93i-gnused-4.8/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/3mx947xcmsyk79izqc8ifv31qafp80pc-gnugrep-3.6/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/xj242al7hq36baipvj2qdfwf7dljq31f-gawk-5.1.0/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/39qygzkhcb9i684w3fhr2kkz5gmcyycd-gnutar-1.32/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/bnpadh78k2qf3hshwapl5s51dj87yykp-gzip-1.10/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/k514dbajcp0wb32rnglvc940gldj549h-bzip2-1.0.6.0.1-bin/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/a2q8136fwwkvigxq3icyd70zllvw45lc-gnumake-4.3/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/kh9l9zpjxsdnx6zi91pk3yich8ivwii4-patch-2.7.6/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
[pid 26474] execve("/nix/store/bap20qjfwfzl49zz11prqdyfdmq7w8ca-xz-5.2.5-bin/bin/foobarbaz", ["foobarbaz"], 0x5640b18f17a0 /* 76 vars */) = -1 ENOENT (No such file or directory)
```
So, albeit all `execve`s fail, for some reason `execvp` doesn't from the perspective of the Rust standard library.

To check whether this is just an issue with the Rust standard library, we can try to use `execvp` in C:
```c
#include <errno.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main() {
  char *argv[] = { NULL };
  int result = execvp("foobarbaz", argv);
  if (result == -1) {
    printf("errno: %d, %s\n", errno, strerror(errno));
  }
}
```
Under AArch64 emulation:
```
$ file test
test: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/081f9rv8l22zhsns0gdw6mgpd5fcdffh-glibc-2.32-37/lib/ld-linux-aarch64.so.1, for GNU/Linux 2.6.32, with debug_info, not stripped
$ ./test 
errno: 2, No such file or directory
```
So, in C things work as expected. So this seems to be a bug in the Rust standard library.

As for `maturinBuildHook`, we could work around this by passing `--interpreter` (it's better to be exact anyway). But we should definitely dig deeper into this problem and report it upstream if it's indeed a bug in Rust's standard library, because this will certainly manifest itself in other places as well.
