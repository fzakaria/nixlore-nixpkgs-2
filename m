From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Mon, 18 Apr 2022 11:05:46 +0000
Message-ID: <168748.rc852045240@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r852045240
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

[OfBorg doesn't particularly like this](https://gist.github.com/GrahamcOfBorg/bbf9fba8fe9b8821d2a5e6f321ff0b6c)
