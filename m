From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.llvmPackages.libcxxStdenv does not produce static c++ binaries
Date: Fri, 05 May 2023 15:26:33 +0000
Message-ID: <111010.c1536424163@nixpkgs.nixlore.dev>
In-Reply-To: <111010@nixpkgs.nixlore.dev>
References: <111010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111010#issuecomment-1536424163
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Ericson2314 @sternenseemann @Mic92  I think I've found a reason why static+llvm stdenvs are broken.

Another issue here is that;

1) The `makeStaticBinaries` stdenv (used to implement `pkgsStatic`) passes `-static` to the linker by setting `NIX_CFLAGS_LINK`:

https://github.com/NixOS/nixpkgs/blob/b8960cd250e06e5f7f3f874815f609a1f7d0a1dd/pkgs/stdenv/adapters.nix#L64

2) GCC's compiler driver or the linker ignores `-Wl,-dynamic-linker=...` if you pass -static.

```
$ nix run nixpkgs#file $(nix build --print-out-paths nixpkgs#pkgsStatic.hello^out)/bin/hello
/nix/store/g6ay1bbrqcli3w51c9ghndw0j1f740ds-hello-static-x86_64-unknown-linux-musl-2.12.1/bin/hello:
ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped
```

:point_up:  This one, built with the gcc stdenv, does not have a dynamic linker set.

2a) LLVM sets a dynamic linker anyway even if you pass `-static`:

```
$ nix build --keep-failed nixpkgs/0d8145a5d81ebf6698077b21042380a3a66a11c7#pkgsStatic.pkgsLLVM.hello
```
:point_up:  This fails during the check phase, because the produced executable segfault on startup.

:point_down: The reason they segfault is because the dynamic linker is running on the (static) binary, which does not work.

```
nix run nixpkgs#file /tmp/nix-build-hello-static-x86_64-unknown-linux-musl-*/hello-*/hello
/tmp/nix-build-hello-static-x86_64-unknown-linux-musl-2.12.1.drv-0/hello-2.12.1/hello: \
ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, \
interpreter /nix/store/8lqwl0x6194hq7q862w8jn2wdxfb97fl-musl-static-x86_64-unknown-linux-musl-1.2.3/lib/ld-musl-x86_64.so.1, \
with debug_info, not stripped
```


3) `-Wl,-dynamic-linker`, inserted by `cc-wrapper`, is intended to be conditionalised on the `$linkType`.

https://github.com/NixOS/nixpkgs/blob/b8960cd250e06e5f7f3f874815f609a1f7d0a1dd/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L176-L177

4) The `$linkType` is inferred from the compiler wrappers arguments, which does not take `$NIX_CFLAGS_LINK` into account, resulting in `$linkType == dynamic` for pkgsStatic derivations.

https://github.com/NixOS/nixpkgs/blob/a1bcfbc198add548c2ed42e8f7beb2fac08c0c7f/pkgs/build-support/wrapper-common/utils.bash#L133-L144

https://github.com/NixOS/nixpkgs/blob/b8960cd250e06e5f7f3f874815f609a1f7d0a1dd/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L34

I think if this is fixed more things will work. I wonder if GCC and/or LLVM should refuse the combination of `-Wl,-dynamic-linker=... -static` in principle.
