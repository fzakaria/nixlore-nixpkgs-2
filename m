From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] WIP: GCC with separated runtime libraries
Date: Sun, 08 Aug 2021 11:10:57 +0000
Message-ID: <132343.rc684757392@nixpkgs.nixlore.dev>
In-Reply-To: <132343.rc684753748@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev> <132343.rc684753748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343#discussion_r684757392
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-ng/11/gcc/default.nix b/pkgs/development/compilers/gcc-ng/11/gcc/default.nix
> @@ -0,0 +1,207 @@
> [...]
> +, perl ? null # lib.optional, for texi2pod (then pod2man)
> +, gmp, mpfr, libmpc, gettext, which, patchelf
> +, libelf                      # lib.optional, for link-time optimizations (LTO)
> +, isl ? null
> +, zlib ? null
> +, name ? "gcc"
> +, gnused ? null
> +, nonRelease ? false, flex ? null, bison ? null # Convenience for working on GCC

This derivation may be called from a bootstrap scope where these libraries are missing.
