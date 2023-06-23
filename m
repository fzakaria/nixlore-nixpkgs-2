From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Fri, 23 Jun 2023 22:03:49 +0000
Message-ID: <239382.rc1240448165@nixpkgs.nixlore.dev>
In-Reply-To: <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240448165
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -43,7 +51,12 @@ for package in *; do
>      fi
>  
>      used_source="$(jq -r '.source' "$version"/.nupkg.metadata)"
> -    for source in "${sources[@]}"; do
> +    # This means a local source was used, which is likely in /nix/store/, so we

Also see comment below. Nuget picks from which source to restore based on response speed. Since dotnet-sdk specific packages are also on nuget.org, that makes this script non-deterministic.

For example, if somebody's HDD is slower than their internet, it may restore dotnet-sdk nugets from nuget.org and improperly add them to the resulted generated file.
