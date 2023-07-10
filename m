From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.0.1 -> 4.1.1
Date: Mon, 10 Jul 2023 22:38:32 +0000
Message-ID: <242569.rc1258978025@nixpkgs.nixlore.dev>
In-Reply-To: <242569.patch.0acafaf34a01@nixpkgs.nixlore.dev>
References: <242569@nixpkgs.nixlore.dev> <242569.patch.0acafaf34a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242569#discussion_r1258978025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pokefinder/default.nix b/pkgs/tools/games/pokefinder/default.nix
> @@ -1,45 +1,72 @@
> [...]
> +    ${imagemagick}/bin/convert "$src/Source/Form/Images/pokefinder.ico[-1]" $out/share/pixmaps/pokefinder.png
> +    runHook postInstall
>    '';
>  
> -  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ] ++ lib.optional (!stdenv.isDarwin) copyDesktopItems;
> +
> +  desktopItems = lib.optional (!stdenv.isDarwin) (makeDesktopItem {

```suggestion
  desktopItems = [ (makeDesktopItem {
```
generating the desktop file on darwin, too, is just easier.
