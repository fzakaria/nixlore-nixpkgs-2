From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 15:43:41 +0000
Message-ID: <155224.rc785459472@nixpkgs.nixlore.dev>
In-Reply-To: <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785459472
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,35 +38,45 @@ buildDotnetModule rec {
> [...]
> +    # Build and copy translations
> +    # https://github.com/PintaProject/Pinta/blob/8b1bcd8802ecdfae1cb85683d1574c26c23b6d6e/Pinta/Pinta.csproj#L35-L39
> +    for po in po/*.po; do
> +      language="$(basename $po .po)"
> +      translation_dir="publish/locale/$language/LC_MESSAGES"
> +      mkdir -p "$translation_dir"
> +      msgfmt "$po" -o "$translation_dir/pinta.mo"
> +    done

I think there is a better way to do this. I got it to compile without errors using this instead:

```
    dotnet msbuild Pinta/Pinta.csproj -target:CompileTranslations
    dotnet msbuild Pinta/Pinta.csproj -target:PublishTranslations
```

However the result was not available on `/build/source/publish` directory. Also, maybe there is a better way to do this that doesn't involve `postFixup`. Maybe I can use `dotnetBuildFlags` instead or something?

CC @IvarWithoutBones.
