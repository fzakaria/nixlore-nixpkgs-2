From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 16:03:36 +0000
Message-ID: <230131.rc1186264735@nixpkgs.nixlore.dev>
In-Reply-To: <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186264735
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

no asserts, because they can block overriding.
