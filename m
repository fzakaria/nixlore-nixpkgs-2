From: "int-index" <int-index@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.python*: disable LTO
Date: Sat, 31 Jul 2021 14:24:55 +0000
Message-ID: <131951.rc680365472@nixpkgs.nixlore.dev>
In-Reply-To: <131951.patch.351f14183c56@nixpkgs.nixlore.dev>
References: <131951@nixpkgs.nixlore.dev> <131951.patch.351f14183c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131951#discussion_r680365472
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -45,7 +45,9 @@
>  # enableLTO is a subset of the enableOptimizations flag that doesn't harm reproducibility.
>  # enabling LTO on 32bit arch causes downstream packages to fail when linking
>  # enabling LTO on *-darwin causes python3 to fail when linking.
> -, enableLTO ? stdenv.is64bit && stdenv.isLinux
> +# enabling LTO with musl and dynamic linking fails with a linker error although it should
> +# be possible as alpine is doing it: https://github.com/alpinelinux/aports/blob/a8ccb04668c7729e0f0db6c6ff5f25d7519e779b/main/python3/APKBUILD#L82
> +, enableLTO ? stdenv.is64bit && stdenv.isLinux && !(stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isDynamic)

This gives me:

```
error: attribute 'isDynamic' missing, at /nix/store/yjiq1xl6yz0vjk5jl59ws4manzkv11v6-source/pkgs/development/interpreters/python/cpython/default.nix:50:83
(use '--show-trace' to show detailed location information)
```
