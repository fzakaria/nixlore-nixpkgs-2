From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 06 Oct 2022 09:37:18 +0000
Message-ID: <194705.rc988815798@nixpkgs.nixlore.dev>
In-Reply-To: <194705.patch.af83b0c6b11c@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev> <194705.patch.af83b0c6b11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r988815798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -27,7 +29,9 @@ final: prev: let
>      # Add all supported builds as attributes
>      allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildCuDnnPackage (removeAttrs file ["fileVersion"]))) supportedVersions;
>      # Set the default attributes, e.g. cudnn = cudnn_8_3_1;
> -    defaultBuild = { "cudnn" = allBuilds.${computeName cuDnnDefaultVersion}; };
> +    defaultBuild = { "cudnn" = if allBuilds ? ${computeName cuDnnDefaultVersion}
> +      then allBuilds.${computeName cuDnnDefaultVersion}
> +      else throw "cudnn-${cuDnnDefaultVersion} does not support your cuda version ${cudaVersion} (or update supportedCudaVersions)"; };

```suggestion
      else throw "cudnn-${cuDnnDefaultVersion} does not support cuda ${cudaVersion}"; };
```
