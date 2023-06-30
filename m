From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Fri, 30 Jun 2023 15:14:49 +0000
Message-ID: <239969.rc1247983814@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244719164@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244719164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1247983814
X-GitHub-Login: SomeoneSerge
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

The manual documents a way to enable MKL at the package set level: https://nixos.org/manual/nixpkgs/unstable/#sec-overlays-alternatives-blas-lapack. Scipy is an important building block, I think we better ensure it's compliant with the documentation. Or did I misunderstand your suggestion?
