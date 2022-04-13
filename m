From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-sanctuary: init at 2.3
Date: Wed, 13 Apr 2022 09:25:06 +0000
Message-ID: <168455.rc849273275@nixpkgs.nixlore.dev>
In-Reply-To: <168455.patch.b0fd9be8a6d1@nixpkgs.nixlore.dev>
References: <168455@nixpkgs.nixlore.dev> <168455.patch.b0fd9be8a6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168455#discussion_r849273275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp -R $name/data $out/lib/unigine/sanctuary
> +
> +    wrapProgram $out/bin/Sanctuary \
> +      --prefix LD_LIBRARY_PATH : $libPath:$out/lib/unigine/sanctuary/bin \
> +      --run "cd $out/lib/unigine/sanctuary"
> +
> +    convert -size 256x256 xc:Transparent -define gradient:center="128,128" -define gradient:vector="128,128 128,128" -define gradient:radii="128,128" -fill radial-gradient:'rgb(164,0,0)-rgb(67,1,3)' -draw "roundRectangle 0,0 256,256 50,50" $name/icon.png
> +    convert $name/icon.png -size 181.991x181.991 -font ${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf -pointsize 181.991 -define gradient:center="128,128" -define gradient:vector="128,128 128,128" -define gradient:radii="46.6974,46.6974" -fill radial-gradient:'rgb(249,197,46)-rgb(218,144,31)' -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' $name/icon.png

```suggestion
    convert -size 256x256 xc:Transparent -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
      -define gradient:radii="128,128" -fill radial-gradient:'rgb(164,0,0)-rgb(67,1,3)' \
      -draw "roundRectangle 0,0 256,256 50,50" $name/icon.png
    convert ${pname}-${version}/icon.png -size 181.991x181.991 -font ${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf \
      -pointsize 181.991 -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
      -define gradient:radii="46.6974,46.6974" -fill radial-gradient:'rgb(249,197,46)-rgb(218,144,31)' \
      -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' ${pname}-${version}/icon.png
```
