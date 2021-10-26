From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: create nuget source seperately from package
Date: Tue, 26 Oct 2021 21:12:34 +0000
Message-ID: <142920.rc736925936@nixpkgs.nixlore.dev>
In-Reply-To: <142920.patch.24bd7b2e9281@nixpkgs.nixlore.dev>
References: <142920@nixpkgs.nixlore.dev> <142920.patch.24bd7b2e9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142920#discussion_r736925936
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -50,10 +50,39 @@ let
>      };
>    });
>  
> -  package = stdenv.mkDerivation (args // {
> +  _nuget-source = stdenvNoCC.mkDerivation {

I could not seem to figure out how to override `runCommand` while accessing it's out path, so i just mimicked its implementation.
