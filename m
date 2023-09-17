From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add libcxxabi include flag for LLVM
Date: Sun, 17 Sep 2023 21:37:25 +0000
Message-ID: <255488.rc1328148545@nixpkgs.nixlore.dev>
In-Reply-To: <255488.patch.accafc0ed36b@nixpkgs.nixlore.dev>
References: <255488@nixpkgs.nixlore.dev> <255488.patch.accafc0ed36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255488#discussion_r1328148545
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
> @@ -255,14 +255,6 @@ in let
> [...]
> -
> -          # Combat "__cxxabi_config.h not found". Maybe this could be fixed by
> -          # copying these headers into libcxx? Note that building libcxx
> -          # outside of monorepo isn't supported anymore, might be related to
> -          # https://github.com/llvm/llvm-project/issues/55632
> -          # ("16.0.3 libcxx, libcxxabi: circular build dependencies")
> -          # Looks like the machinery changed in https://reviews.llvm.org/D120727.
> -          "-I${lib.getDev targetLlvmLibraries.libcxx.cxxabi}/include/c++/v1"

removed old workaround
