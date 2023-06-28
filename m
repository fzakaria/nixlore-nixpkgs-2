From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 28 Jun 2023 09:32:21 +0000
Message-ID: <230131.rc1244951911@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186264735@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186264735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1244951911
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

> Only I think blas and lapack come from the outer package set (nixpkgs#blas, not nixpkgs#python3Packages.blas).

CallPackage should pick it up if I am correct

> I still don't see any reason we expose blas.provider instead of blas in numpy.passthru, so I think we shouldn't be doing that

I don't know anymore why that was. Maybe that should be changed throughout?

> Only I think `blas` and `lapack` come from the outer package set (`nixpkgs#blas`, not `nixpkgs#python3Packages.blas`). But the idea is the same, only that it's even coarser granularity: you overlay the entire nixpkgs to achieve mutual compatibility. We can also add `meta.broken = blas != numpy.blas`. I still don't see any reason we expose `blas.provider` instead of `blas` in `numpy.passthru`, so I think we shouldn't be doing that
> 
> RE: `python3.override`
> 
> ```
>   pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
>     (python-final: python-prev: { ... })
>   ];
> ```

That would have an effect on the entire nixpkgs then (all interpreters + every package using any of these).
