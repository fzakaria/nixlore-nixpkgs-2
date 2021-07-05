From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Mon, 05 Jul 2021 18:46:18 +0000
Message-ID: <128856.c874278991@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#issuecomment-874278991
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a typical template I use for MPI/OpenMP packages which have a check phase:
```
preCheck = ''
  export OMP_NUM_THREADS=1 # or 2 if you want to also test some OpenMP parallelism.
  export HYDRA_IFACE=lo
  export OMPI_MCA_rmaps_base_oversubscribe=1
'';
```
