From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Tue, 19 Jan 2021 13:18:08 +0000
Message-ID: <105799.rc560168717@nixpkgs.nixlore.dev>
In-Reply-To: <105799.patch.f99dc3a55f6e@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev> <105799.patch.f99dc3a55f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#discussion_r560168717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/libc++abi.nix b/pkgs/development/compilers/llvm/7/libc++abi.nix
> @@ -20,7 +21,9 @@ stdenv.mkDerivation {
>      patch -p1 -d $(ls -d libcxx-*) -i ${../libcxx-0001-musl-hacks.patch}
>    '';
>  
> -  cmakeFlags = stdenv.lib.optional (!enableShared) "-DLIBCXXABI_ENABLE_SHARED=OFF";
> +  cmakeFlags =
> +     stdenv.lib.optional standalone "-DLLVM_ENABLE_LIBCXX=ON" ++
> +     stdenv.lib.optional (!enableShared) "-DLIBCXXABI_ENABLE_SHARED=OFF";

```suggestion
     lib.optional standalone "-DLLVM_ENABLE_LIBCXX=ON" ++
     lib.optional (!enableShared) "-DLIBCXXABI_ENABLE_SHARED=OFF";
```
