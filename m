From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Thu, 15 Jun 2023 17:17:17 +0000
Message-ID: <235624.rc1231330590@nixpkgs.nixlore.dev>
In-Reply-To: <235624.rc1220150329@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev> <235624.rc1220150329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1231330590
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

> I was a little disappointed (per discussion) to see this break and tried but failed to argue that the old behaviour should be kept.

Thanks for trying anyways 🙂

> Having a patch to fix this does seem unfortunate if it could be handled by updating `CMAKE_INSTALL_RPATH`. Which seems a big if.

I think ^ would work but I believe we'd have to add LLVM's lib dir to `CMAKE_INSTALL_RPATH` in the build of every LLVM dependent (which seems untenable — without something like a setup hook that does this we'd break out-of-nixpkgs use cases I think).

Does ^ match your understanding? Perhaps I'm missing something.
