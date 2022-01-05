From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Wed, 05 Jan 2022 06:52:39 +0000
Message-ID: <153441.rc778582327@nixpkgs.nixlore.dev>
In-Reply-To: <153441.patch.a655bc02a78c@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev> <153441.patch.a655bc02a78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#discussion_r778582327
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -9,17 +8,32 @@ stdenv.mkDerivation rec {
> [...]
> +    # We need the unwrapped binutils and clang:
> +    # We also want to build a fat library with x86_64, arm64, arm64e in there.
> +    # Because we use the unwrapped tools, we need to provide -isystem for headers
> +    # and the library search directory for libdl.
> +    PATH=${darwin.binutils-unwrapped}/bin:${llvmPackages_13.clang-unwrapped}/bin:$PATH \
> +      clang -arch x86_64 -arch arm64 -arch arm64e \
> +      -isystem ${llvmPackages_13.clang.libc}/include \
> +      -isystem ${llvmPackages_13.libclang.lib}/lib/clang/13.0.0/include \

```suggestion
      -isystem ${llvmPackages_13.libclang.lib}/lib/clang/*/include \
```
