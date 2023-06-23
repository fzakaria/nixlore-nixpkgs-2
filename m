From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Fri, 23 Jun 2023 21:38:50 +0000
Message-ID: <239382.rc1240427031@nixpkgs.nixlore.dev>
In-Reply-To: <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240427031
X-GitHub-Login: mdarocha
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

What happens when there is already a source named `local`?
