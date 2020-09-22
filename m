From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.7.2 -> 5.8.1
Date: Tue, 22 Sep 2020 20:51:28 +0000
Message-ID: <98485.rc493025967@nixpkgs.nixlore.dev>
In-Reply-To: <98485.patch.6bbfd17e34b0@nixpkgs.nixlore.dev>
References: <98485@nixpkgs.nixlore.dev> <98485.patch.6bbfd17e34b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98485#discussion_r493025967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -4,32 +4,37 @@
> [...]
> +, gmp
> +, mpfr
>  , enableCuda ? false
>  , cudatoolkit
>  }:
>  
> +# Use compatible indexing for lapack and blas used
> +assert (blas.isILP64 == lapack.isILP64);

Could we move the assertion to `buildInputs` so that people can fix the situation locally using `suitesparse.override` when the assertion fails?
