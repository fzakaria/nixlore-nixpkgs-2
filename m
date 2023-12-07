From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:08:20 +0000
Message-ID: <258614.rc1418145371@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418145371
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -0,0 +1,359 @@
> [...]
> +
> +          # Combat "__cxxabi_config.h not found". Maybe this could be fixed by
> +          # copying these headers into libcxx? Note that building libcxx
> +          # outside of monorepo isn't supported anymore, might be related to
> +          # https://github.com/llvm/llvm-project/issues/55632
> +          # ("16.0.3 libcxx, libcxxabi: circular build dependencies")
> +          # Looks like the machinery changed in https://reviews.llvm.org/D120727.
> +          "-I${lib.getDev targetLlvmLibraries.libcxx.cxxabi}/include/c++/v1"

As mentioned, this was gone in #255488.
