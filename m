From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: create nuget source seperately from package
Date: Tue, 26 Oct 2021 12:15:13 +0000
Message-ID: <142920.rc736472747@nixpkgs.nixlore.dev>
In-Reply-To: <142920.patch.24bd7b2e9281@nixpkgs.nixlore.dev>
References: <142920@nixpkgs.nixlore.dev> <142920.patch.24bd7b2e9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142920#discussion_r736472747
X-GitHub-Login: SuperSandro2000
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

would be nice to have meta here.
