From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_11_8: init, with support for jetsons
Date: Wed, 12 Oct 2022 08:45:34 +0000
Message-ID: <194791.rc993170780@nixpkgs.nixlore.dev>
In-Reply-To: <194791.rc989411045@nixpkgs.nixlore.dev>
References: <194791@nixpkgs.nixlore.dev> <194791.rc989411045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791#discussion_r993170780
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -18,14 +19,20 @@ final: prev: let
> [...]
>      # Add all supported builds as attributes
> -    allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildTensorRTPackage (removeAttrs file ["fileVersionCuda"]))) supportedVersions;
> +    allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildTensorRTPackage (removeAttrs file [ "fileVersionCuda" ]))) supportedVersions;
>      # Set the default attributes, e.g. tensorrt = tensorrt_8_4;
> -    defaultBuild = { "tensorrt" = allBuilds.${computeName tensorRTDefaultVersion}; };
> -  in allBuilds // defaultBuild;
> +    defaultBuildName = computeName tensorRTDefaultVersion;
> +    defaultBuild =

Fix seems good to me.

We create an attribute `tensorr_${version}` for every available `tensorrt` version. Then we add a `tensorrt` attribute (so without version`, however, for cudatoolklit 11.8 there is no compatible `tensorrt`, and hence we cannot add a default.

In the future we might need a fix like this for the other extensions as well.
