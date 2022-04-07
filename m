From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Thu, 07 Apr 2022 13:18:14 +0000
Message-ID: <167016.rc845124982@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc843189726@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc843189726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r845124982
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -81,12 +89,7 @@ stdenv.mkDerivation {
> [...]
>      # embarking into unknown and unsupported territory when doing so.
> -    broken = let cudaVer = lib.getVersion cudatoolkit; in
> -      !(
> -        lib.versionAtLeast cudaVer minCudaVersion
> -        && lib.versionAtLeast maxCudaVersion cudaVer
> -      );
> -
> +    broken = !(elem cudatoolkit.majorMinorVersion supportedCudaVersions);

We can change it all to use x,y,z instead, but then you get a lot of versions in the list probably, at which point ranges or list of ranges may be a better option.
