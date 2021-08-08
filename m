From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] WIP: GCC with separated runtime libraries
Date: Sun, 08 Aug 2021 10:41:39 +0000
Message-ID: <132343.rc684753748@nixpkgs.nixlore.dev>
In-Reply-To: <132343.patch.3381374d4cf2@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev> <132343.patch.3381374d4cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343#discussion_r684753748
X-GitHub-Login: SuperSandro2000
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

Please stop adding new occurrences of ``? null``. If the feature flag is deactivated the package is no evaluated and does not need to be overwritten to null.
