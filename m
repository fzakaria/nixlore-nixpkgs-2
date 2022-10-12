From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_11_8: init, with support for jetsons
Date: Wed, 12 Oct 2022 11:02:48 +0000
Message-ID: <194791.rc993312553@nixpkgs.nixlore.dev>
In-Reply-To: <194791.rc993171148@nixpkgs.nixlore.dev>
References: <194791@nixpkgs.nixlore.dev> <194791.rc993171148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791#discussion_r993312553
X-GitHub-Login: SomeoneSerge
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

I thought so too, but then I realized I'd have to use it with an interpolation: `? ${defaultBuildName}`. Wasn't sure if that's better than `hasAttr`

Anyway, @ dguibert handles this differently in # 194705 and I'm yet to have looked at it thoroughly
