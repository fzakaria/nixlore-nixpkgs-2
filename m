From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 10 May 2021 03:48:47 +0000
Message-ID: <117591.rc629032547@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc628914480@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc628914480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r629032547
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -181,13 +182,28 @@ let
> [...]
>    in {
>  
>      compiler-rt = callPackage ./compiler-rt ({ inherit llvm_meta; } //
> +      (lib.optionalAttrs (stdenv.hostPlatform.useLLVM or false) {
> +        stdenv = overrideCC stdenv buildLlvmTools.lldClangNoCompilerRtWithLibc;
> +      }));
> +
> +    compiler-rt-nolibc = callPackage ./compiler-rt ({ inherit llvm_meta; } //

Ok.
