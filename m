From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-libflame: init at 2.2
Date: Sun, 09 Aug 2020 18:12:55 +0000
Message-ID: <94991.rc467612544@nixpkgs.nixlore.dev>
In-Reply-To: <94991.rc467596625@nixpkgs.nixlore.dev>
References: <94991@nixpkgs.nixlore.dev> <94991.rc467596625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94991#discussion_r467612544
X-GitHub-Login: danieldk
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

> Is there a way we can hook into @matthewbauer's nice `alternatives` implementation to provide `AMD BLIS` as a `blas` provider, the way we do for Intel MKL and openblas?

This should already work. E.g.:

```
❯ nix-build -E 'with import ./default.nix { overlays = [(self: super: { blas = (super.blas.override { blasProvider = self.amd-blis; }); lapack = (super.lapack.override { lapackProvider = self.amd-libflame; } ); } )]; }; finalfusion-utils'
/nix/store/3lljihln5hph2qxl4d5lhnpg0h53w05x-finalfusion-utils-0.11.2
❯ nix-store -qR result | egrep '(blis|flame)'
/nix/store/d9cssd4xp6d2jy5gazwfpksmpl1wc62v-amd-blis-2.2
/nix/store/66gx4lk596va3kvs97gbyyshyfhb42g8-amd-libflame-2.2
```
