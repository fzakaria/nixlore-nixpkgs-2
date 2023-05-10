From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 10 May 2023 07:49:42 +0000
Message-ID: <230131.rc1189493257@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186264735@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186264735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1189493257
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -19,10 +21,15 @@
>  , libxcrypt
>  }:
>  
> +assert blas.provider == numpy.blas;

> The assert here is to ensure that when one attempts an override they override both scipy and numpy. IIRC, a similar assert is used for cudaPackages in several places, so if this change is rejected, we probably should update these as well

The issue is explained in this older thread https://github.com/NixOS/nixpkgs/issues/36229.
