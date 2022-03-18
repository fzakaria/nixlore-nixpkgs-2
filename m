From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Fri, 18 Mar 2022 09:55:37 +0000
Message-ID: <161221.rc829849122@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r829849122
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-heaven/default.nix b/pkgs/applications/graphics/unigine-heaven/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +        wrapProgram $out/bin/heaven --prefix LD_LIBRARY_PATH : ${libglvnd}/lib:$out/bin:${openal}/lib --run "cd $out/lib/unigine/heaven/"
> +
> +        convert $out/lib/unigine/heaven/data/launcher/icon.png -resize 128x128 $out/share/icons/Heaven.png
> +        for RES in 16 24 32 48 64 128 256
> +        do
> +            mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
> +            convert $out/lib/unigine/heaven/data/launcher/icon.png -resize $RESx$RES $out/share/icons/hicolor/"$RES"x"$RES"/apps/Heaven.png

The variables in the -resize argument should probably also be quoted?
