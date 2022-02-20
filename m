From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sun, 20 Feb 2022 07:40:11 +0000
Message-ID: <161003.rc810583403@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r810583403
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -16,24 +16,21 @@ convertDesktopFile() {
> [...]
> -      convert "$pixmap" "$out/Applications/${name}.app/Contents/Resources/${newIconName%.xpm}.png"
> -      (( i +=1 ));
> +        local newIconName=$(mktemp --suffix=.png);
> +        convertedPixMaps+=($newIconName)
> +        convert "$pixmap" "$newIconName"
>      done
>  
> +    png2icns "$out/Applications/${name}.app/Contents/Resources/${name}.icns" "${iconFiles[@]}" "${convertedPixMaps[@]}"

I tried something similar; unfortunately, you hit this problem:

```
Bad dimensions: PNG file '/nix/store/7g946nsnmslg4vqsayjskj37fmy3zcqz-element-desktop-1.10.1/share/icons/hicolor/96x96/apps/element.png' is 96x96
```

It turns out the `.icns` only allows specific resolutions of png files.  Not only that, for some resolutions, only specific bit depths are permitted. See the big switch statement [here](https://github.com/kornelski/libicns/blob/1137b6f67eed87fe7a31c7de5325686422bc4568/src/icns_utils.c#L536l).  At that point I gave up trying to convert icons to the `.icns` format!
