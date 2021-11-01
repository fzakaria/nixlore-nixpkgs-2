From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: pull upstream brotli fix for gcc-11
Date: Mon, 01 Nov 2021 19:23:57 +0000
Message-ID: <144137.rc740470077@nixpkgs.nixlore.dev>
In-Reply-To: <144137.rc740369046@nixpkgs.nixlore.dev>
References: <144137@nixpkgs.nixlore.dev> <144137.rc740369046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137#discussion_r740470077
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -45,6 +45,18 @@ edk2 = buildStdenv.mkDerivation {
> [...]
> +    # Pull upstream fix for gcc-11 build.
> +    (fetchpatch {
> +      name = "gcc-11-vla.patch";
> +      url = "https://github.com/google/brotli/commit/0a3944c8c99b8d10cc4325f721b7c273d2b41f7b.patch";
> +      sha256 = "10c6ibnxh4f8lrh9i498nywgva32jxy2c1zzvr9mcqgblf9d19pj";
> +      # Apply submodule patch to subdirectory: "a/" -> "BaseTools/Source/C/BrotliCompress/brotli/"
> +      stripLen = 1;
> +      extraPrefix = "BaseTools/Source/C/BrotliCompress/brotli/";

I'm a bit worried about `-fshort-wchar` used all over the place to compile `brotli` and others: `edk2> gcc  -c ... -fshort-wchar -fno-strict-aliasing -fwrapv -fno-delete-null-pointer-checks -g -O2  brotli/c/enc/metablock.c -o brotli/c/enc/metablock.o`. `edk2` also overrides standard headers like `stddef.h` and `stdlib.h`: https://github.com/tianocore/edk2/tree/master/MdeModulePkg/Library/BrotliCustomDecompressLib

Not sure if it's a bug or feature. Probably a feature given that `edk2` is a toolchain to generate PE-COFFs with 16-bit wchar string ABI.

We could probably reuse `brotli` attribute's `.src` and `.patch` inputs (is it something that occasionally doe in `nixpkgs`? I'm curious to look at the example). https://github.com/tianocore/edk2/blob/master/MdeModulePkg/Library/BrotliCustomDecompressLib/BrotliCustomDecompressLib.inf#L42 would have to be kept in sync with `brotli` updates. Sounds slightly fragile.
