From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 16:56:31 +0000
Message-ID: <128015.rc659192300@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc658266262@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc658266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659192300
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

> Naively, I'd like to also not require packages in the argument list to default.nix in case mpi or openssh disappear somehow (unlikely, but I like to be prepared regardless).

They won't disappear and if so there is going to be a treewide change fixing it.

> Can we keep this as is, or is there a stronger argument for removing the default null values in the argument list?

No. openssh it is not required when it is behind a lib.option(s) and is not being evaluated. There is no need to allow it be overwritten to null. This is very discouraged for normal packages and only causes bugs with some overwrites. Please remove that.
