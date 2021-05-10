From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 10 May 2021 03:52:14 +0000
Message-ID: <117591.rc629033368@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc628914377@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc628914377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r629033368
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -131,6 +131,7 @@ let
>          echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
>        '' + lib.optionalString (!stdenv.targetPlatform.isWasm) ''
>          echo "--unwindlib=libunwind" >> $out/nix-support/cc-cflags
> +        echo "-lunwind" >> $out/nix-support/cc-ldflags

Maybe we should make this only Android and `useLLVM`.
