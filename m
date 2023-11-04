From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Sat, 04 Nov 2023 18:03:44 +0000
Message-ID: <147289.rc1382437911@nixpkgs.nixlore.dev>
In-Reply-To: <147289.rc1382359121@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.rc1382359121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r1382437911
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
> @@ -24,15 +32,29 @@ stdenv.mkDerivation rec {
> [...]
>      ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
>  
> +  buildFlags = lib.optional headersOnly "generate-cxx-headers";
> +  installTargets = lib.optional headersOnly "install-cxx-headers";
> +
> +  # At this point, cxxabi headers would be installed in the dev output, which
> +  # prevents moveToOutput from doing its job later in the build process.
> +  postInstall = lib.optionalString (!headersOnly) ''

After `installPhase`, libcxxabi headers get installed to `$dev` while all other headers get installed to `$out`. This causes problems because `moveToOutput` requires the destination directory to be empty beforehand.
```console
❯ cat default.nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.llvmPackages_13.libcxx.overrideAttrs (_: {
  postInstall = "";
})
❯ nix-build
...
-- Installing: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++experimental.a
post-installation fixup
Moving /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/include to /nix/store/jgwba7i7c802n8l0mbhsmxx05br6j43d-libcxx-13.0.1-dev/include
mv: cannot move '/nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/include/c++' to '/nix/store/jgwba7i7c802n8l0mbhsmxx05br6j43d-libcxx-13.0.1-dev/include/c++': Directory not empty
error: builder for '/nix/store/7gamcq7782qc7h23qvzf3rvnlvp2bmqf-libcxx-13.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > -- Installing: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++.1.0.dylib
       > -- Installing: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++.1.dylib
       > -- Installing: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++.dylib
       > -- Installing: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++.a
       > /nix/store/21apr3mbmghnkd6zy2axxli2s36js3n8-clang-wrapper-11.1.0/bin/ranlib: file: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++.a(functional.cpp.o) has no symbols
       > /nix/store/21apr3mbmghnkd6zy2axxli2s36js3n8-clang-wrapper-11.1.0/bin/ranlib: file: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++.a(typeinfo.cpp.o) has no symbols
       > -- Installing: /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/lib/libc++experimental.a
       > post-installation fixup
       > Moving /nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/include to /nix/store/jgwba7i7c802n8l0mbhsmxx05br6j43d-libcxx-13.0.1-dev/include
       > mv: cannot move '/nix/store/v331jri254xij8a9fw8livmvzmfba1hk-libcxx-13.0.1/include/c++' to '/nix/store/jgwba7i7c802n8l0mbhsmxx05br6j43d-libcxx-13.0.1-dev/include/c++': Directory not empty
       For full logs, run 'nix log /nix/store/7gamcq7782qc7h23qvzf3rvnlvp2bmqf-libcxx-13.0.1.drv'.
```
