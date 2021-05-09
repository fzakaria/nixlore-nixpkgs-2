From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Sun, 09 May 2021 16:42:08 +0000
Message-ID: <117591.rc628914377@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r628914377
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

The previous line wasn't enough?
