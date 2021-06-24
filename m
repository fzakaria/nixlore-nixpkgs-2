From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Thu, 24 Jun 2021 20:38:22 +0000
Message-ID: <128015.rc658266262@nixpkgs.nixlore.dev>
In-Reply-To: <128015.r692142750@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.r692142750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r658266262
X-GitHub-Login: SuperSandro2000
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

mpi is an alias to openmpi.
