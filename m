From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasilibc: add flag for thread support; add extra test case
Date: Thu, 19 Dec 2024 17:29:51 +0000
Message-ID: <241739.rc1892830615@nixpkgs.nixlore.dev>
In-Reply-To: <241739.patch.9828e38e334e@nixpkgs.nixlore.dev>
References: <241739@nixpkgs.nixlore.dev> <241739.patch.9828e38e334e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241739#discussion_r1892830615
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
> @@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
>        # libcxx appears to require unwind and doesn't pull it in via other means.
>        "-DLIBCXX_ADDITIONAL_LIBRARIES=unwind"
>      ] ++ lib.optionals stdenv.hostPlatform.isWasm [
> -      "-DLIBCXX_ENABLE_THREADS=OFF"
> +      "-DLIBCXX_ENABLE_THREADS=${if stdenv.cc.libc.hasThreads then "ON" else "OFF"}"

Please use `lib.cmakeBool`
