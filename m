From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 21:53:56 +0000
Message-ID: <155224.rc785507935@nixpkgs.nixlore.dev>
In-Reply-To: <155224.rc785477349@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.rc785477349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785507935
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

> I'm not quite sure how the PublishDir flags works though, shouldn't that be set to $out in some way? It looks like files are directly copied there.

`PublishDir` seeems to be kinda of a temporary directory that stores some build artefacts. Them it copies the contents of `PublishDir` to the output.
