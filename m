From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 18:48:11 +0000
Message-ID: <194634.rc990410323@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990265244@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990265244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990410323
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -71,7 +71,8 @@ stdenv.mkDerivation rec {
>        "-DLIBCXX_ENABLE_THREADS=OFF"
>        "-DLIBCXX_ENABLE_FILESYSTEM=OFF"
>        "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
> -    ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
> +    ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF"
> +    ++ lib.optional headersOnly "-DLIBCXX_ENABLE_ABI_LINKER_SCRIPT=OFF";

It's currently using clang 11 (what [`llvmPackages` on darwin currently defaults to](https://github.com/NixOS/nixpkgs/blob/0bfabe2e11e091a4d37fca285e5f2a3cc45e01f2/pkgs/top-level/all-packages.nix#L14319) which the stdenv picks up).

Using `llvmPackages_14`'s stdenv (either for the full package set or just `libcxx{,abi}`) would definitely fix this issue but I'm a little wary to do so just because it's a departure from what's been done in the past and I'm not sure about the precedent it sets. In general are we concerned about having long dependency chains for packages like these?

Also fwiw, `aarch64-linux` also seems to be affected; same issue. I imagine other platforms that I haven't tested may also be missing some libc functionality (for Darwin it's because `at_quick_exit`/`quick_exit` aren't implemented) and would run into this issue.

---

I've been trying to use the `clang` built within the package set to build `libcxxabi` instead of using a "special" stdenv. This is a build configuration `libc++` seems to support (the docs call it a ["bootstrapping build"](https://libcxx.llvm.org/BuildingLibcxx.html#bootstrapping-build)) albeit seemingly not when clang is built "separately". I'm having a little trouble convincing CMake to skip some of its checks for a working C++ compiler; just need to spend some more time puzzling through the LLVM runtimes/libcxx build defs and find the right knobs I think.

If the dependency chain thing is a non-issue though, I'm happy to go that route instead.
