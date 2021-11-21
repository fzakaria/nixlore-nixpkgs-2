From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: use buildDotnetModule
Date: Sun, 21 Nov 2021 22:40:29 +0000
Message-ID: <146935.rc753865062@nixpkgs.nixlore.dev>
In-Reply-To: <146935.patch.1b366cb92b26@nixpkgs.nixlore.dev>
References: <146935@nixpkgs.nixlore.dev> <146935.patch.1b366cb92b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146935#discussion_r753865062
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -102,63 +102,71 @@ let
> [...]
> -      dotnet restore "$projectFile" \
> -        ${lib.optionalString (!enableParallelBuilding) "--disable-parallel"} \
> -        -p:ContinuousIntegrationBuild=true \
> -        -p:Deterministic=true \
> -        --source "${nuget-source}/lib" \
> -        "''${dotnetRestoreFlags[@]}" \
> -        "''${dotnetFlags[@]}"
> +      for project in ''${projectFile[@]}; do

Does this work :thinking: ?
```suggestion
      for project in "''${projectFile[@]}"; do
```
