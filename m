From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Thu, 15 Jun 2023 21:15:47 +0000
Message-ID: <235624.rc1231542870@nixpkgs.nixlore.dev>
In-Reply-To: <235624.rc1220150329@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev> <235624.rc1220150329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1231542870
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/16/llvm/gnu-install-dirs.patch
> @@ -49,8 +49,10 @@ index 057431208322..56f0dcb258da 100644
> [...]
>  +    set(_install_rpath "${LLVM_LIBRARY_OUTPUT_INTDIR}" "${CMAKE_INSTALL_FULL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
>     elseif(UNIX)
> --    set(_install_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
> -+    set(_install_rpath "\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
> +-    set(_build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
> +-    set(_install_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}")
> ++    set(_build_rpath "\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
> ++    set(_install_rpath "\$ORIGIN/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}")

> @rrbutani to confirm, the change, were we not to modify `CMAKE_INSTALL_RPATH`, would just be to change the `gnu-install-dirs` patch's revised from ...
> (snipped)

Yup!

I think it'd be good to leave a comment explaining the situation (like [this](https://github.com/willcohen/nixpkgs/compare/emscripten-wasm2c...rrbutani:nixpkgs:llvm-16-bump#diff-9173dc5067b4d545691792b0062164d5e2297e91ac168f9cbadabeb3527493a6R52-R75)), preferably in the actual `AddLLVM.cmake` file in case anyone ends up looking through it to debug stuff.

> We're already putting in a patch for gnu-install-dirs no matter what, which already broke going from 16.0.1 to 16.0.5 (will soon update to .6), so seems like adding one more change in there isn't the worst thing in the world.

I think the difference is that the rest of the `gnu-install-dirs` patch (IIRC — away from a computer so can't double check right now) is in the process of being upstreamed or is at least upstream-able. Agreed that it's not a huge deal though.
