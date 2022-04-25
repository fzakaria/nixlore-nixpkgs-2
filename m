From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet ecosystem: various fixes
Date: Mon, 25 Apr 2022 19:11:37 +0000
Message-ID: <170300.rc857944883@nixpkgs.nixlore.dev>
In-Reply-To: <170300.rc857944072@nixpkgs.nixlore.dev>
References: <170300@nixpkgs.nixlore.dev> <170300.rc857944072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170300#discussion_r857944883
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -74,13 +74,16 @@ let
> [...]
> +
> +  _nugetDeps = mkNugetDeps { inherit name; nugetDeps = import nugetDeps; };
>  
>    nuget-source = mkNugetSource {
> -    name = "${args.pname}-nuget-source";
> -    description = "A Nuget source with the dependencies for ${args.pname}";
> -    deps = [ _nugetDeps _localDeps ];
> +    name = "${name}-nuget-source";

It should. Derivation name influences the sha. So new versions will force a new realization.
