From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 06:03:23 +0000
Message-ID: <242108.rc1257066785@nixpkgs.nixlore.dev>
In-Reply-To: <242108.rc1257031976@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev> <242108.rc1257031976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#discussion_r1257066785
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -244,6 +244,9 @@ let
>      ++ lib.optionals (langD) [
>        "--with-target-system-zlib=yes"
>      ]
> +    ++ lib.optionals (targetPlatform.system == "x86_64-darwin") [

It’s an Intel-specific issue. The Darwin stdenv rework switched the assembler on x86_64-darwin to the clang integrated assembler. The intent was to match what the platform tools does (Apple has been using the clang assembler since Xcode 12, which uses LLVM 10). It appears there is an assembly optimization that is sensitive to whether there is debug info in the binary. In this case, GCC builds stage 2 with debug info and stage 3 without.

When I use a clang 16 stdenv, its stage 3 disassembly matches the stage 2 from the LLVM build, which is expected. I’m running builds with clang 12, 13, 14, and 15 to confirm when the issue is fixed; but I’m pretty sure it will be clang 12. There was some alignment-related optimizations that were disabled (possibly https://github.com/llvm/llvm-project/commit/a048ce13e32daa255d26533c00da8abd0b67e819) due to being sensitive to the presence of debug information (resulting in different assembly).

If that’s the case, I would rather push a fix to cctools-llvm them have GCC explicitly use cctools-port. If this issue is affecting GCC, it could also affect other applications or user code with debug information. It doesn’t seem to be a correctness issue, but it affects code generation in an apparently unwanted way.
