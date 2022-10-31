From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmp: fix cross compile
Date: Mon, 31 Oct 2022 15:28:38 +0000
Message-ID: <197674.rc1009555719@nixpkgs.nixlore.dev>
In-Reply-To: <197674.rc1009298344@nixpkgs.nixlore.dev>
References: <197674@nixpkgs.nixlore.dev> <197674.rc1009298344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197674#discussion_r1009555719
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/openmp/default.nix b/pkgs/development/compilers/llvm/10/openmp/default.nix
> @@ -15,7 +16,9 @@ stdenv.mkDerivation rec {
>    src = fetch pname "0i4bn84lkpm5w3qkpvwm5z6jdj8fynp7d3bcasa1xyq4is6757yi";
>  
>    nativeBuildInputs = [ cmake perl ];
> -  buildInputs = [ llvm ];
> +  buildInputs = [
> +    (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)

Here's why: if I simply use targetLlvm, then `pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_14.openmp` will result in a failed build. The "build" version of the llvm libraries is included instead of the expected "host" version.  I admit I'm not sure why this is the case. There may be a better way to model this.
