From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-libflame: init at 2.2
Date: Sun, 09 Aug 2020 15:25:56 +0000
Message-ID: <94991.rc467596625@nixpkgs.nixlore.dev>
In-Reply-To: <94991.patch.a49a59bc6cb1@nixpkgs.nixlore.dev>
References: <94991@nixpkgs.nixlore.dev> <94991.patch.a49a59bc6cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94991#discussion_r467596625
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/amd-libflame/default.nix b/pkgs/development/libraries/science/math/amd-libflame/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    # Avoid overloading maximum number of arguments.
> +    "--enable-max-arg-list-hack"
> +
> +    # libflame by default leaves BLAS symbols unresolved and leaves it
> +    # up to the application to explicitly link to a BLAS. This is
> +    # problematic for us, since then the BLAS library becomes an
> +    # implicit dependency. Moreover, since the point of the AMD forks
> +    # is to optimized for recent AMD CPUs, link against AMD BLIS.

Is there a way we can hook into @matthewbauer's nice `alternatives` implementation to provide `AMD BLIS` as a `blas` provider, the way we do for Intel MKL and openblas?

This gives you *one* overlay variable that you can update to slice *all* of NixPkgs consistently between openblas / mkl / etc.  The purpose here is to allow someone to slice a numpy / pandas / scipy / tensorflow / pytorch / etc. stack between MKL vs. openblas vs. whatever in O(1) package modifications instead of O(n) with the risk of missing some and ending in an incoherent build.

https://github.com/NixOS/nixpkgs/blob/21be830522ccf027bbf007ddf59409b2ecb1bfe9/doc/using/overlays.xml#L140-L262
