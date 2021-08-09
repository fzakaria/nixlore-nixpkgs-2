From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: add desktop item
Date: Mon, 09 Aug 2021 09:24:47 +0000
Message-ID: <111042.rc685039484@nixpkgs.nixlore.dev>
In-Reply-To: <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
References: <111042@nixpkgs.nixlore.dev> <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111042#discussion_r685039484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -87,6 +101,20 @@ with lib; stdenv.mkDerivation rec {
> [...]
> +      if [ ! -e icon_"$size"x"$size"x32.png ]
> +      then
> +        convert -resize "$size"x"$size" icon_1024x1024x32.png icon_"$size"x"$size"x32.png
> +      fi
> +      install -Dm644 icon_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/Rack.png
> +    done;
> +
> +    copyDesktopItems

```suggestion
    runHook postInstall
```

Also please add the preHook.
