From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-libflame: init at 2.2
Date: Sun, 09 Aug 2020 18:42:06 +0000
Message-ID: <94991.rc467615295@nixpkgs.nixlore.dev>
In-Reply-To: <94991.rc467596625@nixpkgs.nixlore.dev>
References: <94991@nixpkgs.nixlore.dev> <94991.rc467596625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94991#discussion_r467615295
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

That's fantastic!  Can you update the manual to advertise this nice feature?
