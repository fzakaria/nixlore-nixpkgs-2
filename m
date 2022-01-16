From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 18:14:02 +0000
Message-ID: <155224.rc785477349@nixpkgs.nixlore.dev>
In-Reply-To: <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785477349
X-GitHub-Login: thiagokokada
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

I tried using here instead:

- `dotnetBuildFlags = [ "-p:BuildTranslations=true" "-p:PublishDir=/build/source/publish" ]`
- `dotnetInstallFlags = [ "-p:BuildTranslations=true" "-p:PublishDir=/build/source/publish" ]`
- `dotnetFlags = [ "-p:BuildTranslations=true" "-p:PublishDir=/build/source/publish" ]`

However, none of them worked. As far I understand looking at the Pinta source code:

- `dotnetBuildFlags` will not work since this is not a `dotnet build` step
- `dotnetInstallFlags` will trigger a `dotnet publish` step and could work since this is what upstream [uses](https://github.com/PintaProject/Pinta/blob/2fcd1e0be544fb2ced5fb288f2313f696d83a5f2/.github/workflows/build.yml#L106), however we have a [single output](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-dotnet-module/default.nix#L220) during `installPhase` so it is not triggering the `CompileTranslations,PublishTranslations` target (or something else, I am not a specialist in dotnet)
- `dotnetFlags` is a last attempt since it adds the flags everywhere, however even them it didn't work
- BTW, I didn't found any step in `buildDotnetModule` that triggers a `dotnet msbuild`, and I am also not sure the different between `dotnet build` and `dotnet msbuild` steps

This is why I did it this way. It is kinda ugly though so if there is some way to fix this, help is welcome.

CC @IvarWithoutBones.
