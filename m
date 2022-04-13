From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-sanctuary: init at 2.3
Date: Wed, 13 Apr 2022 10:55:56 +0000
Message-ID: <168455.rc849349990@nixpkgs.nixlore.dev>
In-Reply-To: <168455.patch.b0fd9be8a6d1@nixpkgs.nixlore.dev>
References: <168455@nixpkgs.nixlore.dev> <168455.patch.b0fd9be8a6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168455#discussion_r849349990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      -define gradient:radii="46.6974,46.6974" -fill radial-gradient:'rgb(249,197,46)-rgb(218,144,31)' \
> +      -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' ${pname}-${version}/icon.png
> +
> +    for RES in 16 24 32 48 64 128 256; do
> +      mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
> +      convert $name/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Sanctuary.png
> +    done
> +    convert $name/icon.png -resize 128x128 $out/share/icons/Sanctuary.png

```suggestion
      convert ${pname}-${version}/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Sanctuary.png
    done
    convert ${pname}-${version}/icon.png -resize 128x128 $out/share/icons/Sanctuary.png
```
