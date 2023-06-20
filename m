From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Tue, 20 Jun 2023 18:21:31 +0000
Message-ID: <238771.rc1235651133@nixpkgs.nixlore.dev>
In-Reply-To: <238771.rc1235459961@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev> <238771.rc1235459961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235651133
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -35,6 +38,10 @@
>    SRD = true;
>    REAXFF = true;
>  }
> +# Extra cmakeFlags to add as "-D${attr}=${value}"
> +, extraCmakeFlags ? {}
> +# Extra `buildInputs` - meant for packages that require more inputs
> +, extraBuildInputs ? []

> Is there a particular motivation why you want to add MPI in that fashion, and deviate from the widely used 'withMpi' pattern?

I just don't see a reason why we would treat `mpi` differently then other "packages" and optional dependencies for this package. I want all of the switches and knobs of this package to have the same interface.

> It requires, for example, additional binaries from the mpi package, such as mpirun.

I understand. If people use `lammps` in their development environment, now they can simply add `lammps-mpi.passthru.extraBuildInputs` to their devShell's `buildInputs`, and get the same `mpi` as that of `lammps-mpi`.
