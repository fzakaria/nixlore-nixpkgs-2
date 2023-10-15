From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Sun, 15 Oct 2023 02:56:56 +0000
Message-ID: <220520.rc1359735897@nixpkgs.nixlore.dev>
In-Reply-To: <220520.rc1359403392@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev> <220520.rc1359403392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#discussion_r1359735897
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -155,6 +155,7 @@ let
>        extraBuildCommands = ''
>          echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
>          echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
> +        echo "-L${targetLlvmLibraries.libunwind}/lib" >> $out/nix-support/cc-ldflags

`clang` links against libunwind when `-unwindlib=libunwind` is set. Hence if conditioning on `targetPlatform.useLLVM`, `llvmPackages.clangUseLLVM` still cannot find libunwind.
