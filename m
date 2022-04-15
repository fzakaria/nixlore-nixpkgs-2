From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 15 Apr 2022 03:33:27 +0000
Message-ID: <168745.rc851034155@nixpkgs.nixlore.dev>
In-Reply-To: <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r851034155
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,23 +30,42 @@
> [...]
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> +assert cudaSupport -> (let majorIs = cudaPackages.cudaMajorVersion;
>                          in majorIs == "9" || majorIs == "10" || majorIs == "11");
>  
>  # confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudatoolkit == cudatoolkit;
> +# TODO: verify it's OK to equality-compare cudaPackages (which are attrsets, scopes, or whatever)

Yeah, that's a really interesting question. This was a nice ability when dealing with just one derivation. I have no idea how this works on package sets. Maybe @FRidh knows?
