From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Sun, 24 Apr 2022 12:31:04 +0000
Message-ID: <168745.rc857119273@nixpkgs.nixlore.dev>
In-Reply-To: <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r857119273
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,23 +30,60 @@
> [...]
>                          in majorIs == "9" || majorIs == "10" || majorIs == "11");
>  
> -# confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudatoolkit == cudatoolkit;
> +# We expect referential equality of all cudaPackages used to ensure consistency
> +# You can make an overlay and pass the same cudaPackages to pytorch, mpi, and magma
> +# TODO: `==` is an implementation detail; move comparison logic to cudaPackages

^
