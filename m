From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Tue, 22 Feb 2022 04:33:30 +0000
Message-ID: <161003.rc811569756@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc810583403@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc810583403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r811569756
X-GitHub-Login: reckenrode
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

I’d agree if we had a way to specify which type to use, but the version packaged in nixpkgs doesn’t allow that. I assume it will usually do the right thing since its heuristics is all we’ve got. That’s a fork though. The upstream has a clone of `iconutil` that supports `iconset`s, but it hasn’t had a release, and `autoreconf` fails to generate a working `configure` script. Unfortunately, the [master branch][1] of the original upstream is the only way to support retina icons using this tool. 😑

[1]: https://sourceforge.net/p/icns/code/ci/master/tree/
