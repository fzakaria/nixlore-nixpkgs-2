From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: petsc: quick tests failing
Date: Sun, 21 May 2023 16:18:19 +0000
Message-ID: <229328.c1556217578@nixpkgs.nixlore.dev>
In-Reply-To: <229328@nixpkgs.nixlore.dev>
References: <229328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229328#issuecomment-1556217578
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail only when MPI is enabled, however it seems that the all the test scenarios require it or other specific features like CUDA (however, I'm not proficient in the test system used in PETSc). Building with either OpenMPI or MPICH produces the same errors, as does disabling p4est and BLAS/LAPACK.

I've got a strong feeling that the issue is with stale expected test results. I've ran a FEM solver utilizing PETSc 3.19.1 with `doCheck = false;`, and it gave the same results as with an older version 3.14.3 (however, it only utilized CG linear solver and hypre integration). Also, deal.II's tests for PETSc integration pass with the newest version.

Link to the upstream issue: https://gitlab.com/petsc/petsc/-/issues/1386
