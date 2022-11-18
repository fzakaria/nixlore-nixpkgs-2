From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Fri, 18 Nov 2022 17:43:32 +0000
Message-ID: <201485.rc1026715799@nixpkgs.nixlore.dev>
In-Reply-To: <201485.rc1025174749@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.rc1025174749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1026715799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/llvm/default.nix b/pkgs/development/compilers/llvm/14/llvm/default.nix
> @@ -129,6 +129,9 @@ in stdenv.mkDerivation (rec {
>    # E.g. mesa.drivers use the build-id as a cache key (see #93946):
>    LDFLAGS = optionalString (enableSharedLibraries && !stdenv.isDarwin) "-Wl,--build-id=sha1";
>  
> +  # workaround https://github.com/NixOS/nixpkgs/issues/201254
> +  NIX_LDFLAGS = optionalString (stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU) "-lgcc";
> +

You can avoid rebuilds by using
```nix
{
  NIX_LDFLAGS = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then "-lgcc" else null;
}
```
