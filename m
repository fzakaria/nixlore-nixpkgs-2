From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add mpiCheckPhaseHook
Date: Tue, 22 Aug 2023 15:19:08 +0000
Message-ID: <246867.rc1301812496@nixpkgs.nixlore.dev>
In-Reply-To: <246867.patch.587a19e43c61@nixpkgs.nixlore.dev>
References: <246867@nixpkgs.nixlore.dev> <246867.patch.587a19e43c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246867#discussion_r1301812496
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh b/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +      # Fix to make mpich run in a sandbox
> +      export HYDRA_IFACE=lo
> +  fi
> +
> +  if [ "$mpiType" == "MVAPICH" ]; then
> +    # Disable CPU pinning
> +    export MV2_ENABLE_AFFINITY=0
> +  fi

There should only be one.
```suggestion
case $mpiType in
  openmpi)
    # make sure the test starts even if we have less than the requested amount of cores
    export OMPI_MCA_rmaps_base_oversubscribe=1
    # Disable CPU pinning
    export OMPI_MCA_hwloc_base_binding_policy=none
    ;;
  MPICH)
    # Fix to make mpich run in a sandbox
    export HYDRA_IFACE=lo
    ;;
  MVAPICH)
    # Disable CPU pinning
    export MV2_ENABLE_AFFINITY=0
    ;;
esac
```
