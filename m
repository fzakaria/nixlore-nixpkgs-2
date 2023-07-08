From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: match binutils targetPrefix definition
Date: Sat, 08 Jul 2023 23:07:17 +0000
Message-ID: <242316.rc1257384200@nixpkgs.nixlore.dev>
In-Reply-To: <242316.patch.6ebedaddb657@nixpkgs.nixlore.dev>
References: <242316@nixpkgs.nixlore.dev> <242316.patch.6ebedaddb657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242316#discussion_r1257384200
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -77,13 +87,16 @@ stdenv.mkDerivation {
> [...]
> +  '' + lib.optionalString useClangAssembler ''
>      # Use the clang-integrated assembler instead of using `as` from cctools.
>      makeWrapper "${lib.getBin llvmPackages.clang-unwrapped}/bin/clang" "$out/bin/${targetPrefix}as" \
>        --add-flags "-x assembler -integrated-as -c"
>  
> +  '' + lib.optionalString useLLVMArchiver ''
>      ln -s "${lib.getBin llvmPackages.bintools-unwrapped}/bin/llvm-ar" "$out/bin/${targetPrefix}ar"
>      ${linkManPages llvmPackages.llvm-manpages "llvm-ar" "ar"}

My build finally failed, which let me explore the failed build interactively with `nix develop`.

The issue isn’t an incompatibility with `llvm-ar`. What’s happening is llvmPackages.bintools-unwrapped uses `targetPrefix` (unlike other LLVM tools, which do not), resulting in a dangling symlink in a cross build. The following patch fixes the issue for me.

```suggestion
    ln -s "${lib.getBin llvmPackages.bintools-unwrapped}/bin/${targetPrefix}llvm-ar" "$out/bin/${targetPrefix}ar"
    ${linkManPages llvmPackages.llvm-manpages "llvm-ar" "ar"}
```
