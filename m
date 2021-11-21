From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: use buildDotnetModule
Date: Sun, 21 Nov 2021 23:34:29 +0000
Message-ID: <146935.rc753872111@nixpkgs.nixlore.dev>
In-Reply-To: <146935.rc753865062@nixpkgs.nixlore.dev>
References: <146935@nixpkgs.nixlore.dev> <146935.rc753865062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146935#discussion_r753872111
X-GitHub-Login: IvarWithoutBones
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

That's what I tried at first at well, but it doesn't. It doesn't interate over the array. Instead it will run once, with `$project` containing the entire array.
