From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_11_8: init, with support for jetsons
Date: Wed, 12 Oct 2022 08:45:49 +0000
Message-ID: <194791.rc993171148@nixpkgs.nixlore.dev>
In-Reply-To: <194791.patch.8b9c61d5b8f1@nixpkgs.nixlore.dev>
References: <194791@nixpkgs.nixlore.dev> <194791.patch.8b9c61d5b8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791#discussion_r993171148
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -18,14 +19,20 @@ final: prev: let
> [...]
> +    allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildTensorRTPackage (removeAttrs file [ "fileVersionCuda" ]))) supportedVersions;
>      # Set the default attributes, e.g. tensorrt = tensorrt_8_4;
> -    defaultBuild = { "tensorrt" = allBuilds.${computeName tensorRTDefaultVersion}; };
> -  in allBuilds // defaultBuild;
> +    defaultBuildName = computeName tensorRTDefaultVersion;
> +    defaultBuild =
> +      if
> +        builtins.hasAttr defaultBuildName allBuilds then

could use the `?` operator
