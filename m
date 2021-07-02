From: "jedbrown" <jedbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Fri, 02 Jul 2021 12:13:56 +0000
Message-ID: <128856.c872952384@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-872952384
X-GitHub-Login: jedbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `--with-mpi=1` is the default (PETSc configure looks for an MPI if not explicitly specified; nixpkgs will have it in a unique location and thus needs to specify using `--with-mpi-dir=...` or similar).

Having PETSc support p4est without MPI would involve
1. `if self.mpi.found:` before `--enable-mpi` https://gitlab.com/petsc/petsc/-/blob/main/config/BuildSystem/config/packages/p4est.py#L34
2. Ensuring that an `MPI_Comm` is not passed to p4est from C code (compiler should tell you in an attempted build).
