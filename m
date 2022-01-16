From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 20:56:21 +0000
Message-ID: <155224.rc785493411@nixpkgs.nixlore.dev>
In-Reply-To: <155224.rc785477349@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.rc785477349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785493411
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,35 +40,39 @@ buildDotnetModule rec {
> [...]
> -    cp -r Pinta.Resources/icons/hicolor/16x16/* $out/share/icons/hicolor/16x16/
> +    # Build translations
> +    dotnet msbuild Pinta \
> +      -p:ContinuousIntegrationBuild=true \
> +      -p:Deterministic=true \
> +      -target:CompileTranslations,PublishTranslations \
> +      -p:BuildTranslations=true \
> +      -p:PublishDir="$NIX_BUILD_TOP/source/publish"

> dotnetInstallFlags will trigger a dotnet publish step and could work since this is what upstream uses

This is actually a bit different for us, since we seperate the build process with phases. `dotnet publish` is not allowed to compile anything, it can only install stuff. I think that's why it doesn't work here, since the translations need to be compiled.

> BTW, I didn't found any step in buildDotnetModule that triggers a dotnet msbuild, and I am also not sure the different between dotnet build and dotnet msbuild steps

`dotnet build` (and many other `dotnet` subcommands) trigger msbuild internally, while still allowing you to define msbuild properties. `dotnet msbuild -restore` and `dotnet build` are the same, according to their documentation.

Looking at upstream, these targets should all run automatically. The following snippet might work? 
```nix
dotnetBuildFlags = [ "-p:BuildTranslations=true" ];
dotnetInstallFlags = [ "-p:BuildTranslations=true" "-p:PublishDir=${placeholder "out"}/lib/${pname}" ]; # Install target depends on `BuildTranslations` too
```

Setting `PublishDir` might not be required at all, but im not entirely sure.

The `CompileTranslations` target runs [prior to `dotnet build`](https://github.com/PintaProject/Pinta/blob/8b1bcd8802ecdfae1cb85683d1574c26c23b6d6e/Pinta/Pinta.csproj#L35), so I think running it with flags in `dotnet build` should be fine. 

It then gets installed [after `dotnet publish`](https://github.com/PintaProject/Pinta/blob/8b1bcd8802ecdfae1cb85683d1574c26c23b6d6e/Pinta/Pinta.csproj#L42), so I think we can set all flags it needs there as well. I'm not quite sure how the `PublishDir` flags works though, shouldn't that be set to `$out` in some way? It looks like files are directly copied there.
