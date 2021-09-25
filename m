From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Sat, 25 Sep 2021 23:28:28 +0000
Message-ID: <139222.rc716110588@nixpkgs.nixlore.dev>
In-Reply-To: <139222.rc715617371@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.rc715617371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r716110588
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      nuget sources Add -Name nixos -Source "$PWD/nixos"
> +      nuget init "${_nugetDeps}" "$PWD/nixos"
> +
> +      # This is required due to https://github.com/NuGet/Home/issues/4413.
> +      mkdir -p $HOME/.nuget/NuGet
> +      cp $HOME/.config/NuGet/NuGet.Config $HOME/.nuget/NuGet
> +
> +      dotnet restore --source "$PWD/nixos" ${projectFile} ''${dotnetRestoreFlags} ''${dotnetFlags}

The arguments should also be quoted in the script.

```suggestion
      dotnet restore --source "$PWD/nixos" ${projectFile} "''${dotnetRestoreFlag[@]}" "''${dotnetFlags[@]}"
```

And the same throughout.
