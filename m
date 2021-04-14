From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 03:28:13 +0000
Message-ID: <117881.rc612911473@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612800757@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612800757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612911473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,211 +1,154 @@
> [...]
> +assert lib.versionAtLeast (lib.strings.getVersion gmp) "6.1.2";
> +assert lib.versionAtLeast arpack.version "3.3.0";
> +assert lib.versionAtLeast curl.version "7.56.0";
> +assert lib.versionAtLeast libssh2.version "1.8.2";
> +assert lib.versionAtLeast libunwind.version "1.1";
> +assert lib.versionAtLeast mpfr.version "4.0.2";
> +assert lib.versionAtLeast pcre2.version "10.30";
> +# Can not assert for BLAS and LAPACK due to multiple providers, Julia uses:

Nixpkgs allows you to [select the BLAS backend](https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack), so there is no guarantee that what we will be building with is actually OpenBLAS.
