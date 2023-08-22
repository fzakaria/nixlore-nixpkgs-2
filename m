From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add mpiCheckPhaseHook
Date: Tue, 22 Aug 2023 20:31:59 +0000
Message-ID: <246867.rc1302165353@nixpkgs.nixlore.dev>
In-Reply-To: <246867.rc1301814638@nixpkgs.nixlore.dev>
References: <246867@nixpkgs.nixlore.dev> <246867.rc1301814638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246867#discussion_r1302165353
X-GitHub-Login: markuskowa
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

In the build sandbox this is rather unlikely, but it could happen in a nix-shell.
