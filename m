From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:34:51 +0000
Message-ID: <246577.rc1283139583@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1282514751@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1282514751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1283139583
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_COMPILER_WORKS=ON"
>    ] ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

d72b64dedd6a056261f0dfa64c4ecd7b96cab85a fixes this, with my first suggestion. I've left the `-nostdlib` in the definition of libcxxabi since it feels more like a libcxxabi issue which could conceivably be fixed some day.
