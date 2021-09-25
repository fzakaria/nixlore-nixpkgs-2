From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 17:04:28 +0000
Message-ID: <107056.rc716071795@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r716071795
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +  ));
> +  hdf5-custom = (hdf5.override (
> +    (lib.optionalAttrs enableMPI {
> +      mpiSupport = true;
> +      mpi = libraryMPI;
> +    }) // (lib.optionalAttrs enableSzip {
> +      inherit szip;
> +    })

I think it would be better to:

- Edit the expressions for these hdf packages so that you will be able to `inherit enableSzip enableMpi`.
- Add a passthru to these hdf packages so you'd be able to access the `mpi` and `szip` dependencies used there, here.
