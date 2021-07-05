From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Mon, 05 Jul 2021 17:43:33 +0000
Message-ID: <128856.c874256270@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-874256270
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since you know about openmpi on aarch64: is there anything special required to make check -j when the Makefile calls mpiexec -n 2 on a bunch of mpi executables just built? On linux I must use -j1 to prevent the bot from running out of runners (on my machine it works ok). On aarch64 even with -j1 all tests fail (don't start up properly).
> 
> I am not sure what exactly goes wrong on aarch64 but in connection with MPI there are a few standard pitfalls/re-appearing patterns:
> 
>     * `-n 2` will fail if `openmpi` detects only 1 CPU. Setting `OMPI_MCA_rmaps_base_oversubscribe=1` in the `preCheck` phase helps here.

Thanks, will try!

>     * For everything that is not openmpi but MPICH based one needs to set `HYDRA_IFACE=lo` or the build may fail in a sandbox.

So this also applies to preCheck, as in `export HYDRA_IFACE=lo`?

>     * Not directly MPI related, but setting `OMP_NUM_THREADS=N` to reasonable value helps to avoid an overloaded build machine (happens usually on big machines with a lot of CPUs).

I'm not compiling in OpenMP currently, hoping to get away without setting anything (just in case: `N = np` or `N = 1`?).
