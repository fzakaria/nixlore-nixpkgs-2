From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 12 Jul 2023 12:54:40 +0000
Message-ID: <239969.rc1261138701@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244719164@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244719164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1261138701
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

@SomeoneSerge I documented the blas/lapack overriding nix code for Python. Your review is also welcome.
