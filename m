From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Tue, 14 Dec 2021 16:07:30 +0000
Message-ID: <150655.c993695804@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-993695804
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, this effects bazel-watcher on Darwin (which is currently marked as broken).

I did have a deeper look into this...

Bazel tries to find the C++ compiler and uses the one called "gcc" by default (see https://github.com/bazelbuild/bazel/blob/df2f77c2a8602d1b729b6802ba2bfcac3dc54402/tools/cpp/unix_cc_configure.bzl#L297-L326). But, the bazel package in nixpkgs substitutes "gcc" with "clang" (see https://github.com/NixOS/nixpkgs/blob/2c2a09678ce2ce4125591ac4fe2f7dfaec7a609c/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix#L388-L390)

In a stdenv on Darwin, "clang" is provided by XcodeDefault.xctoolchain which has `clang` and `clang++` wrapper scripts.

Each wrapper script determines if C++ should be "activated" by checking whether it was called with a `++` suffix:
```/nix/store/i7liimm017jj158lh2ac51b1s6ixg639-Toolchains/XcodeDefault.xctoolchain/bin/clang
[[ "/nix/store/shvq72iflm8kz4qmdswhla64qypbhxjg-clang-7.1.0/bin/clang" = *++ ]] && isCxx=1 || isCxx=0
```
Later, the C++ include path is added to the compiler's arguments, but only if in C++ mode:
```
if [[ "$isCxx" = 1 ]]; then
    if [[ "$cxxInclude" = 1 ]]; then
        NIX_CFLAGS_COMPILE_x86_64_apple_darwin+=" $NIX_CXXSTDLIB_COMPILE_x86_64_apple_darwin"
    fi
    if [[ "$cxxLibrary" = 1 ]]; then
        NIX_CFLAGS_LINK_x86_64_apple_darwin+=" $NIX_CXXSTDLIB_LINK_x86_64_apple_darwin"
    fi
fi
```
Without the include path, any attempt to compile C++ sources using any of the standard C++ headers fail.

Trying to use `export CC=clang++` while building indeed fixes the problem for C++ sources, but fails to compile C sources that are not prepared to be compiled as C++.

Bottom line: Bazel assumes a generic compiler tool, which it expects to select the language automatically depending on the file's extension, but the tooling in nixpkgs only provides distinct scripts for C / C++ which need to be called accordingly.
