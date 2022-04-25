From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet ecosystem: various fixes
Date: Mon, 25 Apr 2022 19:10:50 +0000
Message-ID: <170300.rc857944072@nixpkgs.nixlore.dev>
In-Reply-To: <170300.patch.eb9124ee572e@nixpkgs.nixlore.dev>
References: <170300@nixpkgs.nixlore.dev> <170300.patch.eb9124ee572e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170300#discussion_r857944072
X-GitHub-Login: SuperSandro2000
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

Does that invalidate with version updates?
