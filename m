From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Fri, 24 Sep 2021 13:34:15 +0000
Message-ID: <139222.rc715617371@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r715617371
X-GitHub-Login: oxalica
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

I assume `projectFile` is the relative path to the project file, which is from upstream. I think we should escape them with `lib.escapeShellArg`.
