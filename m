From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Sat, 14 Oct 2023 14:15:42 +0000
Message-ID: <220520.rc1359403392@nixpkgs.nixlore.dev>
In-Reply-To: <220520.patch.810cef75ba11@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev> <220520.patch.810cef75ba11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#discussion_r1359403392
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -155,6 +155,7 @@ let
>        extraBuildCommands = ''
>          echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
>          echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
> +        echo "-L${targetLlvmLibraries.libunwind}/lib" >> $out/nix-support/cc-ldflags

Given that the library is conditional on !isWasm below and targetPlatform.useLLVM, this should probably be along side that.
