From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add mpiCheckPhaseHook
Date: Tue, 22 Aug 2023 15:20:37 +0000
Message-ID: <246867.rc1301814638@nixpkgs.nixlore.dev>
In-Reply-To: <246867.patch.587a19e43c61@nixpkgs.nixlore.dev>
References: <246867@nixpkgs.nixlore.dev> <246867.patch.587a19e43c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246867#discussion_r1301814638
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh b/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +    version=$(mpichversion)
> +    if [[ "$version" == *"MPICH"* ]]; then
> +      mpiType="MPICH"
> +    fi
> +    if [[ "$version" == *"MVAPICH"* ]]; then
> +      mpiType="MVAPICH"
> +    fi
> +  fi

In the unlikely event of two MPI implementations being present, this will be ambiguous. Maybe add a warning or error for such a case?
