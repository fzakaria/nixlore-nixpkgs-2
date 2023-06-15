From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Thu, 15 Jun 2023 18:42:30 +0000
Message-ID: <235624.rc1231411070@nixpkgs.nixlore.dev>
In-Reply-To: <235624.rc1220150329@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev> <235624.rc1220150329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1231411070
X-GitHub-Login: peterwaller-arm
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

> Still leaning toward the patch, but I suppose switching to the CMAKE variable could be pursued later once it's clearer there's no additional breakage.

I agree with @rrbutani -- the issue is that if LLVM's cmake infrastructure is not patched before it is installed, anything which points itself at the installed LLVM during configure time, when built, will not have the required rpath. The installed LLVM cmake infrastructure ideally should express how to link to the installation at runtime for packages depending on it. Otherwise, users are left expressing how to link it at configure time: If a user wants to develop a package pointing at the LLVM installation, they would also need to set the `CMAKE_INSTALL_RPATH` (since the usual cmake package discovery infrastructure would not be enough to set this).

TL;DR, I can't see a route which isn't patching this at the moment, or having a hook (which would require builds of other packages depending on LLVM to work within the nixpkgs infrastructure to pick up the rpath, I think).

The other ideal situation from nixpkgs point of view (and cmake projects depending on LLVM generally) would be for the upstream patch to be reverted -- but then infrastructure building packages without installing them would need changing to specify that they are doing this (and the build rpath should be dropped).
