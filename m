From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Thu, 01 Apr 2021 12:05:07 +0000
Message-ID: <117591.rc605600592@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc604189952@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc604189952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r605600592
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -33,20 +35,22 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DCMAKE_C_FLAGS=-nodefaultlibs"
>      #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
>      "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
>    ] ++ lib.optionals (bareMetal) [
>      "-DCOMPILER_RT_OS_DIR=baremetal"
>    ];
>  
> +  CFLAGS = (if !bareMetal then "-I${stdenv.cc.libc.dev}/include" else null);

Done.
