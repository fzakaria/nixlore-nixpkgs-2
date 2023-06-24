From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 20:27:46 +0000
Message-ID: <239622.rc1240936994@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240914287@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240914287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240936994
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -112,7 +112,11 @@ let
>      if (nugetDeps != null) then
>        if lib.isDerivation nugetDeps
>        then nugetDeps
> -      else mkNugetDeps { inherit name; nugetDeps = import nugetDeps; }
> +      else mkNugetDeps {
> +        inherit name;
> +        nugetDeps = import nugetDeps;
> +        lockFile = nugetDeps;

I did that change, but I went with `sourceFile` in mkNugetDeps, because `nugetDepsFile` seemed redundant there.
