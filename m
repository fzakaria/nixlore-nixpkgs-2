From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Tue, 06 Jun 2023 18:49:50 +0000
Message-ID: <235624.rc1220150329@nixpkgs.nixlore.dev>
In-Reply-To: <235624.patch.251c55700d3e@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev> <235624.patch.251c55700d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1220150329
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

Ah, I'd missed this change in [upstream](https://reviews.llvm.org/D146918): https://github.com/llvm/llvm-project/commit/8f833f88ab78265a8e0ebb0d1522771d67c708a9 (backported to 16.0.5 [here](https://github.com/llvm/llvm-project/commit/b98da4c71edda3df0a0555b1ab63ec52e92252b4)).

As far as I can tell the build rpath vs install rpath issue that ^ aims to address isn't an issue for us (seems like a consequence of FHS) and since this seems to only distinguish between the rpaths on Unix (not darwin) it wouldn't let us drop [these patches](https://github.com/NixOS/nixpkgs/pull/194634/commits/c7231c0b6d8e8a5dc622844780f3ed6f37b06692).

But, as @peterwaller-arm [noted](https://reviews.llvm.org/D146918), dropping `${extra_libdir}` (i.e. `LLVM_LIBRARY_DIR`) from the install rpath on Linux is likely to break rdeps of LLVM in cases where LLVM isn't "installed" alongside the rdep (i.e. at a relative path like `../lib/`). I haven't been able to reproduce this yet (still waiting for my build to finish) but it seems like we will want to restore `${extra_libdir}` in `_install_rpath` (or force `BUILD_WITH_INSTALL_RPATH` to `On` unconditionally).

---

I'd appreciate it if we could hold off on merging this PR for a bit; I will have time to investigate later today.
