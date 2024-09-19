From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Thu, 19 Sep 2024 07:35:57 +0000
Message-ID: <252310.c2360215842@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2360215842
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, I made a quick patch to add `pie` to `pkgsExtraHardening` and built up to some Go binaries with it. It looks like they are now picking the flags correctly and I did not encountered any issue.
> 
> Should we start by doing that to make it a bit easier to start playing with `pie` with limited risks?

I'm attempting something similar, but on a NixOS configuration level (overriding nixpgks with pkgsExtraHardening)

```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 6ad193c8926d..320ec1f82abe 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -330,6 +330,7 @@ let
               "pacret"
               "stackclashprotection"
               "trivialautovarinit"
+              "pie"
             ]
           ) super'.stdenv;
           glibc = super'.glibc.override rec {
```
           
I'm already seeing some failures from Docker dependencies:

`nix build .#pkgsExtraHardening.go-md2man`
`nix build .#pkgsExtraHardening.rootlesskit`

`fork/exec /build/go-build3987390772/b001/lowlevelmsgutil.test: no such file or directory`
`fork/exec /build/go-build1993151711/b001/lowlevelmsgutil.test: no such file or directory`

They both fail during check phase so I'd presume that the binaries produced are non-static and trying to find the ld.so


EDIT: Well it took a while for the build to stop completely.  The big ones failing at this stage of build are `ghc` and `systemd`. 

systemd log:
```
/nix/store/h5rm9c560w30yimclf663fhini2qdy7p-clang-wrapper-18.1.8/bin/clang -std=gnu11 -Wno-compare-distinct-pointer-types -fno-stack-protector -O2 -target bpf -g -c -D__x86_64__ -I. -isystem /usr/include/x86_64-unknown-linux-gnu -idirafter /nix/store/y7vswvh4rfqca70gdihlca6d3f81fjs1-libbpf-1.4.5/include ../src/core/bpf/socket_bind/socket-bind.bpf.c -o src/core/bpf/socket_bind/socket-bind.bpf.unstripped.o
clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/j0n4f6qr4wjl5kb8rdsrksnh37i9pb1b-gcc-13.3.0' [-Wunused-command-line-argument]
error: option 'cf-protection=return' cannot be specified on this target
```

The error seems not related to PIE itself (although it causes some additional noise). Maybe systemd should be using unwrapped clang for the BPF programs?

ghc log:
```
[31m===> Command failed with error code: 1[0m
/nix/store/z7rwqsmgk6p2fshh07907il892ixv79r-binutils-2.42/bin/ld: /nix/store/j0n4f6qr4wjl5kb8rdsrksnh37i9pb1b-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/crtbegin.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
/nix/store/z7rwqsmgk6p2fshh07907il892ixv79r-binutils-2.42/bin/ld: failed to set dynamic section sizes: bad value
[31m===> Command failed with error code: 1[0m
collect2: error: ld returned 1 exit status
/nix/store/z7rwqsmgk6p2fshh07907il892ixv79r-binutils-2.42/bin/ld: /nix/store/j0n4f6qr4wjl5kb8rdsrksnh37i9pb1b-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/crtbegin.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
/nix/store/z7rwqsmgk6p2fshh07907il892ixv79r-binutils-2.42/bin/ld: failed to set dynamic section sizes: bad value
`gcc' failed in phase `Linker'. (Exit code: 1)
collect2: error: ld returned 1 exit status
`gcc' failed in phase `Linker'. (Exit code: 1)
```

This one seems much more cursed. No idea what's going on there.

EDIT: Ok, seems more obvious now. Ghc is trying to link against `crtbegin.o` instead  of `crtbeginS.o`
~~https://github.com/NixOS/nixpkgs/issues/129247 - seems like GHC doesn't support PIE at all~~
