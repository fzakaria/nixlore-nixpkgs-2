From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_15.libcxx: specify `LIBCXX_CXX_ABI_{LIBRARY_PATH,INCLUDE_PATHS}` for all cxxabis
Date: Fri, 08 Sep 2023 02:43:30 +0000
Message-ID: <216273.rc1319293276@nixpkgs.nixlore.dev>
In-Reply-To: <216273.patch.906d39b81518@nixpkgs.nixlore.dev>
References: <216273@nixpkgs.nixlore.dev> <216273.patch.906d39b81518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216273#discussion_r1319293276
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -47,6 +47,15 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./gnu-install-dirs.patch
> +    # See:
> +    #   - https://reviews.llvm.org/D133566
> +    #   - https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1429146432
> +    # !!! Drop in LLVM 16+
> +    (fetchpatch {

I've split this to https://github.com/NixOS/nixpkgs/pull/253936 as it's ready while the other issue still needs reviewing
