From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: create nuget source seperately from package
Date: Tue, 26 Oct 2021 21:10:10 +0000
Message-ID: <142920.rc736924431@nixpkgs.nixlore.dev>
In-Reply-To: <142920.rc736472747@nixpkgs.nixlore.dev>
References: <142920@nixpkgs.nixlore.dev> <142920.rc736472747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142920#discussion_r736924431
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -50,10 +50,20 @@ let
>      };
>    });
>  
> -  package = stdenv.mkDerivation (args // {
> +  nuget-source = runCommand "${args.pname}-nuget-source" {
> +    nativeBuildInputs = [ dotnetPackages.Nuget ];

That's a good idea, I've added both `meta.description` and `meta.license` :+1: 

As for the latter, it matches the spdx ID from the [nuspec files](https://docs.microsoft.com/en-us/nuget/reference/nuspec#license), and sets the appropriate license based off of that.
