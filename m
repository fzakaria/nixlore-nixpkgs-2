From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 28 Jun 2023 05:54:44 +0000
Message-ID: <239969.rc1244719164@nixpkgs.nixlore.dev>
In-Reply-To: <239969.patch.1b10073ecc17@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.patch.1b10073ecc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1244719164
X-GitHub-Login: FRidh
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

Do we *have* to expose these two parameters? If we have not needed it so far, then let's not. It can be added in case someone encounters the issue. This would probably be something for our blas wrapper to deal with.
