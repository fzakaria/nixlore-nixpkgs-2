From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.0.1 -> 4.1.1
Date: Mon, 10 Jul 2023 22:38:07 +0000
Message-ID: <242569.rc1258977793@nixpkgs.nixlore.dev>
In-Reply-To: <242569.patch.0acafaf34a01@nixpkgs.nixlore.dev>
References: <242569@nixpkgs.nixlore.dev> <242569.patch.0acafaf34a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242569#discussion_r1258977793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pokefinder/default.nix b/pkgs/tools/games/pokefinder/default.nix
> @@ -1,45 +1,72 @@
> [...]
> -    cp -R Source/Forms/PokeFinder.app $out/Applications
> +    cp -R Source/PokeFinder.app $out/Applications
> +    runHook postInstall
> +  '' else ''
> +    runHook preInstall
> +    install -D Source/PokeFinder $out/bin/PokeFinder
> +    mkdir -p $out/share/pixmaps
> +    ${imagemagick}/bin/convert "$src/Source/Form/Images/pokefinder.ico[-1]" $out/share/pixmaps/pokefinder.png

```suggestion
    convert "$src/Source/Form/Images/pokefinder.ico[-1]" $out/share/pixmaps/pokefinder.png
```
programs run on the build machine go to nativeBuildInputs
