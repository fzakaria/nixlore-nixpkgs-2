From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Thu, 17 Nov 2022 13:15:39 +0000
Message-ID: <201485.rc1025174749@nixpkgs.nixlore.dev>
In-Reply-To: <201485.patch.176a7a316077@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.patch.176a7a316077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1025174749
X-GitHub-Login: avdv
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

I suppose this change might be the reason that this would cause so many rebuilds, even on Darwin which should really not be effected at all.

Should I change that to add the `NIX_LDFLAGS` attribute optionally?
