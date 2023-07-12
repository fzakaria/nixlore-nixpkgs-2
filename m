From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 12 Jul 2023 12:55:28 +0000
Message-ID: <239969.rc1261139697@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244719164@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244719164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1261139697
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,156 @@
> [...]
>  , libxcrypt
> +, xsimd
> +, blas
> +, lapack
> +# These 2 are used at scipy/meson.build - if you want to override the blas
> +# implementation, you'll likely only need to override blas and lapack deps, but
> +# this might be needed in some cases.
> +, blasName ? blas.pname

And I removed these `blasName ? blas.pname` arguments, as indeed they shouldn't be needed - unless someone is doing something really wrong. Hence I'm marking this conversation as resolved.
