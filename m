From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Tue, 20 Jun 2023 15:40:28 +0000
Message-ID: <238771.rc1235459961@nixpkgs.nixlore.dev>
In-Reply-To: <238771.patch.4a64b8d9f305@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev> <238771.patch.4a64b8d9f305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235459961
X-GitHub-Login: markuskowa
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

I think this an interesting idea to add flexibility to enable all the possible extras, that someone might want. However, I am not sure that adding MPI in that way is the best solution, as it is a bit more special. It requires, for example, additional binaries from the `mpi` package, such as `mpirun`.
Is there a particular motivation why you want to add MPI in that fashion, and deviate from the widely used 'withMpi' pattern?
