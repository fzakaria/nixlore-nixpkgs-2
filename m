From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Tue, 05 Oct 2021 21:21:28 +0000
Message-ID: <139222.rc722716461@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r722716461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +      nuget init "${_nugetDeps}" "$PWD/nixos"
> +
> +      # This is required due to https://github.com/NuGet/Home/issues/4413.
> +      mkdir -p $HOME/.nuget/NuGet
> +      cp $HOME/.config/NuGet/NuGet.Config $HOME/.nuget/NuGet
> +
> +      dotnet restore ${lib.escapeShellArg projectFile} \
> +        ${if !enableParallelBuilding then "--disable-parallel" else ""} \

```suggestion
        ${lib.optionalString (!enableParallelBuilding) "--disable-parallel"} \
```
