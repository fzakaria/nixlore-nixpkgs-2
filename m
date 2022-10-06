From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_11_8: init, with support for jetsons
Date: Thu, 06 Oct 2022 19:29:10 +0000
Message-ID: <194791.rc989411045@nixpkgs.nixlore.dev>
In-Reply-To: <194791.patch.8b9c61d5b8f1@nixpkgs.nixlore.dev>
References: <194791@nixpkgs.nixlore.dev> <194791.patch.8b9c61d5b8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791#discussion_r989411045
X-GitHub-Login: SomeoneSerge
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

I'm only touching this because of [eval errors](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/2163).
But I'm also really overwhelmed reading this piece
