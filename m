From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: fix building emulated x86_64-darwin with jemalloc on aarch64-darwin
Date: Thu, 29 Sep 2022 00:11:33 +0000
Message-ID: <193403.rc982956184@nixpkgs.nixlore.dev>
In-Reply-To: <193403.rc982938082@nixpkgs.nixlore.dev>
References: <193403@nixpkgs.nixlore.dev> <193403.rc982938082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193403#discussion_r982956184
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -133,6 +136,11 @@ in stdenv.mkDerivation rec {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # jemalloc's configure script misdetects the virtual address size on Darwin under Rosetta 2.
> +    # See https://github.com/jemalloc/jemalloc/issues/1997
> +    # Using a value of 48 should work on both aarch64-darwin and x86_64-darwin.

done
