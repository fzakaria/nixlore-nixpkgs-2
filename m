From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 07:35:05 +0000
Message-ID: <168748.rc851117691@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851117691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,8 +1,13 @@
>  { stdenv
>  , lib
> -, cudatoolkit
> +, zlib
> +, cudaVersion
> +, cudaMajorVersion
> +, cudatoolkit # only used for .cc
> +, libcublas

this needs to have ? null for older cudatoolkit versions since the attribute does not exist then
