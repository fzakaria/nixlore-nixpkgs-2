From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 01:22:20 +0000
Message-ID: <168745.rc855698743@nixpkgs.nixlore.dev>
In-Reply-To: <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r855698743
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,23 +30,58 @@
> [...]
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> +assert cudaSupport -> (let majorIs = cudaPackages.cudaMajorVersion;
>                          in majorIs == "9" || majorIs == "10" || majorIs == "11");
>  
>  # confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudatoolkit == cudatoolkit;
> +# TODO: verify it's OK to equality-compare cudaPackages (which are attrsets, scopes, or whatever)

Where do we stand on this question? Has anyone been able to run a quick test?
