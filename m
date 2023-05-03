From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang won't build for bpf target
Date: Wed, 03 May 2023 05:13:47 +0000
Message-ID: <176128.c1532462947@nixpkgs.nixlore.dev>
In-Reply-To: <176128@nixpkgs.nixlore.dev>
References: <176128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176128#issuecomment-1532462947
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm running into a similar problem with `NIX_HARDENING_ENABLE` , in particular it contains `stackprotector` by default.

```
$ NIX_HARDENING_ENABLE=stackprotector make minimal_legacy V=1 
clang -g -O2 -target bpf -D__TARGET_ARCH_x86                  \
             -I.output -I../../libbpf/include/uapi -I../../vmlinux/x86/ -idirafter /nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/include -idirafter /nix/store/x4gv7fim8cv0k2w6nymxcak091x20i71-gmp-with-cxx-6.2.1-dev/include -idirafter /nix/store/9ds9182sf8z6ily9ja84ak19bns7lja8-libmpc-1.3.1/include -idirafter /nix/store/wd2hnkbbd2399ad8jgp4rs5sy5yyqpn4-mpfr-4.2.0-dev/include -idirafter /nix/store/qw69i0vd26184fwd0jswhf4z775z9f5h-flex-2.6.4/include -idirafter /nix/store/dzz0hpwd6wyffmbd1w44hkdikixyl80y-ncurses-6.4-dev/include -idirafter /nix/store/1rnfmlkyxnh2djxggyyiyifvar5l67i6-zstd-1.5.4-dev/include -idirafter /nix/store/rmxg33s5z1qrv8ygc932phs2q5qfmy48-elfutils-0.189-dev/include -idirafter /nix/store/690y9yy6bqbj9ypzbw9jg1x1dfaydspb-zlib-1.2.13-dev/include -idirafter /nix/store/qgbwhmkkflal1kvmjdbqlzaz0fd7qanv-pahole-1.24-unstable-2023-03-02/include -idirafter /nix/store/rr72zkk9gkwcpg1azzdfdpb8g1h4qh81-lz4-1.9.4-dev/include -idirafter /nix/store/2lv0933qh0js4pdhvz2g847z4k5c3bvh-gdb-13.1/include -idirafter /nix/store/vds09lwvdjbv9gqb3588azcvcz149pw4-python3-3.10.10-env/include -idirafter /nix/store/kd98npria0775xxb7dpgd3nz0p9223ci-clang-wrapper-15.0.7/resource-root/include -idirafter /nix/store/2yqq5627yd9i5rba8r4div57jc2092y8-glibc-2.35-224-dev/include                \
             -c minimal_legacy.bpf.c -o .output/minimal_legacy.tmp.bpf.o
clang-15: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/p975i9blgmkjfxpnlvdmm0xvjg573b6l-gcc-12.2.0' [-Wunused-command-line-argument]
minimal_legacy.bpf.c:22:5: error: A call to built-in function '__stack_chk_fail' is not supported.
int handle_tp(void *ctx)
    ^
1 error generated.
```

which can be trimmed down to:
```
$ clang -fstack-protector-strong -target bpf -D__TARGET_ARCH_x86 -I.output -c minimal_legacy.bpf.c  -o test
clang-15: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/p975i9blgmkjfxpnlvdmm0xvjg573b6l-gcc-12.2.0' [-Wunused-command-line-argument]
minimal_legacy.bpf.c:22:5: error: A call to built-in function '__stack_chk_fail' is not supported.
int handle_tp(void *ctx)
    ^
1 error generated.
```

That's a bit difficult though, the script would have to explicitly look for target in its parameters and forbid some hardening? other default hardening options seem ok e.g. building with `NIX_HARDENING_ENABLE='fortify pic strictoverflow format relro bindnow' make minimal_legacy` works

It's easy to work around by forcing the variable, but we're then losing hardening for the host part of the program which isn't what we want.
