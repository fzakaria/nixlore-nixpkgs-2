From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 15:17:54 +0000
Message-ID: <128015.rc659179559@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc658266262@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc658266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659179559
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p4est-sc/default.nix b/pkgs/development/libraries/p4est-sc/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, which, gnum4, autoconf, automake, libtool, pkgconf
> +, p4est-sc-debugEnable ? true, p4est-sc-mpiSupport ? true
> +, mpi ? null, openmpi ? null, openssh ? null, zlib
> +}:
> +
> +# we prefer MPICH over OpenMPI; call accordingly
> +assert p4est-sc-mpiSupport -> mpi != null;
> +assert p4est-sc-mpiSupport && mpi == openmpi -> openssh != null;

Thanks for your comments, they helped a lot. I've updated the PR accordingly.

> mpi is an alias to openmpi.

I saw that, however, I myself prefer using on overlay with mpi = mpich. I'd like p4est to work with both (or without mpi, obviously). With openmpi, running make check requires openssh. Conversely, with mpich, openssh is not required.

I'd like to keep the dependencies minimal in any case. Naively, I'd like to also not require packages in the argument list to default.nix in case mpi or openssh disappear somehow (unlikely, but I like to be prepared regardless). Can we keep this as is, or is there a stronger argument for removing the default null values in the argument list?
