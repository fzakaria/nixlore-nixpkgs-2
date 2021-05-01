From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Sat, 01 May 2021 09:03:54 +0000
Message-ID: <111487.rc624468743@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r624468743
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -13,21 +13,18 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
>  
>    NIX_CFLAGS_COMPILE = [
>      "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"
>    ];
>  
>    cmakeFlags = [
> +    "-DCOMPILER_RT_OS_DIR="

IIUC, this causes `libclang_rt.osx.a` to be installed to `$out/lib`, instead `$out/lib/darwin` as it was previously, which means it can no longer be found by the linker driver, which always uses `darwin` (see [MachO::AddLinkRuntimeLib](https://github.com/llvm/llvm-project/blob/1fdec59bffc11ae37eb51a1b9869f0696bfd5312/clang/lib/Driver/ToolChains/Darwin.cpp#L1070-L1075)). I noticed it trying to cross compile `m4` for `aarch64-darwin`, but I don't yet know how it works on `x86_64-darwin`.

Previously
```
result
└── lib
    ├── darwin
    │   ├── libclang_rt.cc_kext.a
    │   └── libclang_rt.osx.a
    ├── libclang_rt.cc_kext.a -> darwin/libclang_rt.cc_kext.a
    └── libclang_rt.osx.a -> darwin/libclang_rt.osx.a
```

Now
```
result
└── lib
    ├── libclang_rt.cc_kext.a
    └── libclang_rt.osx.a
```
