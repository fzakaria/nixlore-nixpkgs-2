From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 06:59:07 +0000
Message-ID: <168748.rc851098335@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851098335
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -89,7 +89,7 @@ in stdenv.mkDerivation {
>      # official version constraints (as recorded in default.nix). In some cases
>      # you _may_ be able to smudge version constraints, just know that you're
>      # embarking into unknown and unsupported territory when doing so.
> -    broken = !(elem cudatoolkit.majorMinorVersion supportedCudaVersions);
> +    broken = !(elem cudaPackages.cudatoolkit.majorMinorVersion supportedCudaVersions);

can also use the `cudaPackages.cudaVersion attribute`
