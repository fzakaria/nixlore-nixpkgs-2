From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Fri, 02 Jul 2021 12:23:59 +0000
Message-ID: <128856.c872958327@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-872958327
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, `--with-mpi=1` is the default (PETSc configure looks for an MPI if not explicitly specified; nixpkgs will have it in a unique location and thus needs to specify using `--with-mpi-dir=...` or similar).

That matches with my experience.  We can leave the nix logic as is since petsc
builds fine with and without mpi (tested without mpi and p4est both).

> Having PETSc support p4est without MPI would involve
> 1. `if self.mpi.found:` before `--enable-mpi` https://gitlab.com/petsc/petsc/-/blob/main/config/BuildSystem/config/packages/p4est.py#L34
> 2. Ensuring that an `MPI_Comm` is not passed to p4est from C code (compiler should tell you in an attempted build).

I'm too constrained to look into 1. myself.  For 2., it would be ok to pass
sc_MPI_COMM_WORLD to p4est without MPI, which gets replaced trivially.
