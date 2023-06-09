From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Fri, 09 Jun 2023 22:20:25 +0000
Message-ID: <235624.rc1224842552@nixpkgs.nixlore.dev>
In-Reply-To: <235624.rc1220150329@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev> <235624.rc1220150329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1224842552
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

Apologies for the delay.

----

I ended up just adding `${extra_libdir}` back to `_install_rpath`: https://github.com/rrbutani/nixpkgs/commit/666014fe2c731540675c94747431da8b468f8df7; this unbreaks the `x86_64-linux` build. (I haven't tested darwin/aarch64-linux yet but I think it should be fine; if you cherry-pick that commit we can have ofborg give it a go)

I feel a little uneasy adding a patch that has no route to being upstreamed but unfortunately this seems like the least-worst solution; our other options (updating LLVM rdeps to add to `CMAKE_INSTALL_RPATH` either manually or via a setup hook or applying patches to rdeps) all seem too disruptive or brittle.

Despite the discussion on the [differential](https://reviews.llvm.org/D146918) this does _seem_ like a pretty common usecase (depending on a prebuilt/standalone LLVM). For example, other distros do provide LLVM dev packages with `AddLLVM.cmake` and friends (i.e. Ubuntu's [`llvm-15-dev`](https://launchpad.net/ubuntu/+source/llvm-toolchain-15)). It's not apparent to me if/how this patch doesn't break those flows; is it just FHS (assuming the install dir for LLVM and the dependent ends up being some subdir in `/usr/lib`)?

I'd feel better about this if some of the other LLVM nixpkgs maintainers took a look; perhaps I'm missing something obvious.

cc: @alyssais @RaitoBezarius @Ericson2314 @sternenseemann
