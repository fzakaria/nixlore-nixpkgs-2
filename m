From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 03:28:11 +0000
Message-ID: <125184.rc643625606@nixpkgs.nixlore.dev>
In-Reply-To: <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r643625606
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
> @@ -39,8 +40,12 @@ let
>      ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>        "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
>        "-DCLANG_TABLEGEN=${buildLlvmTools.libclang.dev}/bin/clang-tblgen"
> +    ] ++ lib.optionals enablePolly [
> +      "-DWITH_POLLY=ON"

I'm building clang to check if this makes polly available. I don't think this will break anything though.
