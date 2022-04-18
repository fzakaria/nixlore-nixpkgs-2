From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Mon, 18 Apr 2022 16:22:47 +0000
Message-ID: <168748.rc852234943@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc852045240@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc852045240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r852234943
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +23,53 @@
> [...]
>    majorMinorPatch = version: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
>    version = majorMinorPatch fullVersion;
> -in stdenv.mkDerivation {
> -  name = "cudatoolkit-${cudatoolkit.majorVersion}-cudnn-${version}";
>  
> +  cudatoolkit_root =
> +    if useCudatoolkitRunfile
> +    then lib.warn "Building cudnn against run-file based cudatoolkit instead of redist packages" cudatoolkit

Deleted `lib.warn`
