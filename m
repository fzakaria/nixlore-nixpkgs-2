From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: assemble full clang toolchain
Date: Fri, 18 Sep 2020 06:02:59 +0000
Message-ID: <94427.rc490720414@nixpkgs.nixlore.dev>
In-Reply-To: <94427.patch.1aa04cadc239@nixpkgs.nixlore.dev>
References: <94427@nixpkgs.nixlore.dev> <94427.patch.1aa04cadc239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94427#discussion_r490720414
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/libc++abi.nix b/pkgs/development/compilers/llvm/7/libc++abi.nix
> @@ -1,4 +1,5 @@
>  { stdenv, cmake, fetch, libcxx, llvm, version
> +, standalone ? false

This has very similar effects to `stdenv.hostPlatform.useLLVM`, in supporting bootstraping an llvm/clang based toolchain. Though useLLVM is only defined in versions 8, 9, 10 and 11. We should find a consistent approach to this. If possible I'd like to remove `useLLVM` from `llvm/*/libc++abi.nix` for something reusable that describes its effects.
