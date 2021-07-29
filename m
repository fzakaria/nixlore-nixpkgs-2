From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.python*: disable LTO
Date: Thu, 29 Jul 2021 13:30:20 +0000
Message-ID: <131951.rc679151998@nixpkgs.nixlore.dev>
In-Reply-To: <131951.patch.351f14183c56@nixpkgs.nixlore.dev>
References: <131951@nixpkgs.nixlore.dev> <131951.patch.351f14183c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131951#discussion_r679151998
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -45,7 +45,9 @@
>  # enableLTO is a subset of the enableOptimizations flag that doesn't harm reproducibility.
>  # enabling LTO on 32bit arch causes downstream packages to fail when linking
>  # enabling LTO on *-darwin causes python3 to fail when linking.
> -, enableLTO ? stdenv.is64bit && stdenv.isLinux
> +# enabling LTO with musl fails with a linker error although it should be possible
> +# as alpine is doing it: https://github.com/alpinelinux/aports/blob/a8ccb04668c7729e0f0db6c6ff5f25d7519e779b/main/python3/APKBUILD#L82
> +, enableLTO ? stdenv.is64bit && stdenv.isLinux && stdenv.hostPlatform.libc == "glibc"

So far the issue has only been confirmed with musl, so `!stdenv.hostPlatform.isMusl`
