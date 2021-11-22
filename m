From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 12:05:16 +0000
Message-ID: <141212.rc754207868@nixpkgs.nixlore.dev>
In-Reply-To: <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754207868
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
> +, fetchFromGitHub
> +, makeWrapper
> +, llvm
> +, clang-unwrapped
> +, lld
> +, avrgcc
> +, go
> +, gcc-arm-embedded

Note that recent versions of TinyGo no longer need a GCC/binutils toolchain. Everything is included already: clang as C compiler, lld as linker, and picolibc/compiler-rt as libc.
(Eventually, it'll hopefully also drop the avrgcc dependency but that's a bit more complicated.)
