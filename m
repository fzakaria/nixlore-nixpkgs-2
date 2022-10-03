From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Mon, 03 Oct 2022 19:37:20 +0000
Message-ID: <194276.rc986153057@nixpkgs.nixlore.dev>
In-Reply-To: <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.patch.824d40aa0400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r986153057
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -204,7 +198,7 @@ stdenvNoCC.mkDerivation (args // {
>              fi
>  
>              # Since mktemp is used this will be empty if the script didnt succesfully complete
> -            ! test -s "$depsFile" && rm -rf "$depsFile"
> +            test -s "$depsFile" || rm -rf "$depsFile"

this was causing errors on exit from fetch-deps
