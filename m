From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Fri, 31 Jul 2020 08:07:02 +0000
Message-ID: <93912.rc463466357@nixpkgs.nixlore.dev>
In-Reply-To: <93912.rc463319752@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.rc463319752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r463466357
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
> @@ -9,22 +9,36 @@ stdenv.mkDerivation {
> [...]
> +    INCLUDE_FIX="-I $PWD/projects/clang/include"
> +    INCLUDE_FIX+=" -I $PWD/build/projects/clang/include"
> +
> +    cmakeFlagsArray+=(-DCMAKE_CXX_FLAGS="$INCLUDE_FIX")
>    '';
>  
> -  cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=OFF" ];
> +  buildFlags = [ "clangBasic" "libtapi" ];

This is required after removing `clang_6.cc` from buildInputs. I'm guessing it's an undeclared dependency in the build system. If this isn't specified then the build fails with:

```
  In file included from /tmp/nix-build-libtapi-1000.10.8.drv-0/source/src/llvm/projects/libtapi/lib/Core/Architecture.cpp:18:
  In file included from /private/tmp/nix-build-libtapi-1000.10.8.drv-0/source/src/llvm/projects/clang/include/clang/Basic/Diagnostic.h:18:
  /private/tmp/nix-build-libtapi-1000.10.8.drv-0/source/src/llvm/projects/clang/include/clang/Basic/DiagnosticIDs.h:71:10: fatal error: 'clang/Basic/DiagnosticCommonKinds.inc' file not found
  #include "clang/Basic/DiagnosticCommonKinds.inc"
           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  1 error generated.
```

> we're already building it elsewhere, so i was hoping we could leave it off

I'm making a bit of an assumption that "clangBasic" is a small internal clang target and not something that should be shared between builds, but a quick web search doesn't show up documentation for what it contains. The [library definition][clangBasic] is fairly small.

[clangBasic]: https://github.com/llvm/llvm-project/blob/9b04fec0021112d913058e81bf864e4f33c33dcc/clang/lib/Basic/CMakeLists.txt
