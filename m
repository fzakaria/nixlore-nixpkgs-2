From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Wed, 10 May 2023 09:33:21 +0000
Message-ID: <230131.rc1189631688@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186264735@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186264735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1189631688
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -19,10 +21,15 @@
>  , libxcrypt
>  }:
>  
> +assert blas.provider == numpy.blas;

> In the current state of things you can just ... @doronbehar 

Personally, I find this rather obscure: blas is scipy's direct dependency, but we cannot just override it, we have to override numpy instead. The actual "reason" I'm making `blas` an explicit argument, however, is that from `numpy.blas` (evaluates into `mkl` in case of `blas = prev.blas.override { blasProvider = final.mkl; }`) we cannot infer the correct pkg-config target name. With the blas-switching derivation the pkg-config target is fixed at `cblas`, as far as I can tell.

The reason I put the `assert` is because previously it wasn't possible to have un-synchronized `numpy.blas` and `scipy.blas`, but with the new interface it is and even likely to happen by accident (e.g. if one had a local override like your `scipy-myblas`, then it could still evaluate, but scipy its propagated numpy would be silently using different BLAS implementations)

I see the convenience argument, but global overlays are same cost in LOC (assuming there's a binary cache), are safer, and this PR doesn't break them.

I also haven't looked into why `numpy` exposes `blas.provider` instead of just `blas`.

Further thoughts?

@FRidh I'll switch to `meta.broken`, and later open a PR to migrate cuda packages as well
