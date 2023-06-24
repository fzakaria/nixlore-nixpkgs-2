From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 00:15:44 +0000
Message-ID: <239382.rc1240535567@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240427031@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240427031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240535567
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -263,6 +272,11 @@ stdenvNoCC.mkDerivation (args // {
>          chmod -R +w "$src"
>  
>          cd "$src"
> +
> +        # this needs to be done in src/ in case there's a local config which
> +        # clears the global sources
> +        dotnet nuget add source -n local "${localSource}"

Fair point.  I'll make something more unlikely to collide.
