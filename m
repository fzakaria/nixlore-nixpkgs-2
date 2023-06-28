From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 28 Jun 2023 06:00:27 +0000
Message-ID: <230131.rc1244723078@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186264735@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186264735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1244723078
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

> You are right - if a scipy dependent that also depends on `blas` will want to override `blas` it will have to:
> 
> ```nix
> scipy-dependent = super.scipy-dependent.override {
>   scipy = super.scipy.override {
>     numpy = super.numpy.override {
>       blas = self.myblas;
>     };
>   };
> };
> ```
> 
> And this indeed escalates

You can override blas for the python package set only.
