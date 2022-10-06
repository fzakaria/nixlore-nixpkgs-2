From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 06 Oct 2022 09:37:43 +0000
Message-ID: <194705.rc988816174@nixpkgs.nixlore.dev>
In-Reply-To: <194705.patch.ad6aeedf56c6@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev> <194705.patch.ad6aeedf56c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r988816174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -24,7 +24,9 @@ final: prev: let
>      # Add all supported builds as attributes
>      allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildTensorRTPackage (removeAttrs file ["fileVersionCuda"]))) supportedVersions;
>      # Set the default attributes, e.g. tensorrt = tensorrt_8_4;
> -    defaultBuild = { "tensorrt" = allBuilds.${computeName tensorRTDefaultVersion}; };
> +    defaultBuild = { "tensorrt" = if allBuilds ? ${computeName tensorRTDefaultVersion}
> +      then allBuilds.${computeName tensorRTDefaultVersion}
> +      else throw "tensorrt-${tensorRTDefaultVersion} does not support your cuda version ${cudaVersion} (or update supportedCudaVersions)"; };

```suggestion
      else throw "tensorrt-${tensorRTDefaultVersion} does not support cuda ${cudaVersion}"; };
```
