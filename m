From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 15 Apr 2022 03:45:17 +0000
Message-ID: <168745.rc851036728@nixpkgs.nixlore.dev>
In-Reply-To: <168745.rc851034155@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.rc851034155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r851036728
X-GitHub-Login: SomeoneSerge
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

My assumption was that Nix would shallowly compare the expressions, sort of as symbols. That'd be somewhat restrictive but tolerable: it'd essentially mean that users shouldn't mix cuda/cudnn instances coming from different evaluations of nixpkgs, but should write an overlay and evaluate a single consistent nixpkgs world
