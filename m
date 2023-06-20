From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Tue, 20 Jun 2023 19:44:52 +0000
Message-ID: <238771.rc1235751101@nixpkgs.nixlore.dev>
In-Reply-To: <238771.rc1235459961@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev> <238771.rc1235459961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235751101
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

> I just don't see a reason why we would treat mpi differently then other "packages" and optional dependencies for this package. I want all of the switches and knobs of this package to have the same interface.

It's probably a matter of taste how special mpi is. I would argue that MPI changes the runtime environment, which requires extra tools to even run the binary and thus has a special standing amongst the inputs. 

> I understand. If people use lammps in their development environment, now they can simply add lammps-mpi.passthru.extraBuildInputs to their devShell's buildInputs, and get the same mpi as that of lammps-mpi.

Yes, that would work. When mpi is in `propagatedBuildInputs` it would even work without special intervention.

Using `extraBuildInputs` is a bit of a paradigm shift, that is not widely used (but an interesting approach). Wouldn't it be better to have uniform solution?
