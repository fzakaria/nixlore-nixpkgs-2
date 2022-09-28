From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: fix building emulated x86_64-darwin with jemalloc on aarch64-darwin
Date: Wed, 28 Sep 2022 23:25:49 +0000
Message-ID: <193403.rc982938082@nixpkgs.nixlore.dev>
In-Reply-To: <193403.patch.3552d5bda0f4@nixpkgs.nixlore.dev>
References: <193403@nixpkgs.nixlore.dev> <193403.patch.3552d5bda0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193403#discussion_r982938082
X-GitHub-Login: winterqt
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

We only use jemalloc on x86_64-darwin as of now (we really should do it on all platforms like upstream does, but that's a discussion for another day), maybe we should do this for consistency/clarity? Up to you.

```suggestion
  '' + lib.optionalString stdenv.isDarwin && stdenv.isx86_64 ''
    # jemalloc's configure script misdetects the virtual address size on Darwin under Rosetta 2.
    # See https://github.com/jemalloc/jemalloc/issues/1997
    # Using a value of 48 should work on both emulated and native x86_64-darwin.
```
