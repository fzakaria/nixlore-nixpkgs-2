From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Tue, 31 Oct 2023 21:46:35 +0000
Message-ID: <220520.rc1378195330@nixpkgs.nixlore.dev>
In-Reply-To: <220520.rc1359403392@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev> <220520.rc1359403392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#discussion_r1378195330
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -155,6 +155,7 @@ let
>        extraBuildCommands = ''
>          echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
>          echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
> +        echo "-L${targetLlvmLibraries.libunwind}/lib" >> $out/nix-support/cc-ldflags

It's definitely curious that we gate `-lunwind` on `targetPlatform.useLLVM` but not `--unwindlib=libunwind`.

Tracing back to [where the `-lunwind` was added](https://github.com/NixOS/nixpkgs/commit/37194a325de090747ce5f97a38de4329708c1912#diff-5c97508ac7912c7688e27a77c3ddca9f3c8e5a5fc448d79736561b771ca64cebR125-R126) doesn't reveal any obvious reason for the discrepancy and I'm actually not clear on why the `-lunwind` was needed in the first place (my understanding is that [it's implied](https://github.com/llvm/llvm-project/blob/a78f5c064975f4d597ed1b18206d579748eb91cb/clang/lib/Driver/ToolChains/CommonArgs.cpp#L1887)). Perhaps there were scenarios where the linker was being invoked directly with the expectation that libunwind would be pulled in?

Regardless, doesn't need to block this PR. Adding this `-L` in shouldn't hurt.
