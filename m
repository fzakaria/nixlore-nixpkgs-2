From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 17:13:34 +0000
Message-ID: <230131.rc1186327094@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186264735@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186264735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186327094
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

The assert here is to ensure that when one attempts an override they override both `scipy` and `numpy`. IIRC, a similar assert is used for `cudaPackages` in several places, so if this change is rejected, we probably should update these as well

Previously the synchronization was achieved by putting `numpy.blas` in `buildInputs`. The reason I removed `numpy.blas` was because `numpy.blas` is `blas.provider` rather than `blas`. But as mentioned earlier, I'm not yet sure how to motivate the choice between `blas` and `blas.provider`. I'll have to inspect the history of this derivation, I guess...
