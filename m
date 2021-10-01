From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: fix desktop item
Date: Fri, 01 Oct 2021 05:55:12 +0000
Message-ID: <137096.rc719961486@nixpkgs.nixlore.dev>
In-Reply-To: <137096.rc719345365@nixpkgs.nixlore.dev>
References: <137096@nixpkgs.nixlore.dev> <137096.rc719345365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137096#discussion_r719961486
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -36,6 +36,18 @@ in py.buildPythonApplication rec {
> [...]
> +
> +    for size in 16 32 128 256 512
> +    do
> +      mkdir -p $out/share/icons/hicolor/$size\x$size
> +      cp $src/resources/images/friture.iconset/icon_$size\x$size.png $out/share/icons/hicolor/$size\x$size/friture.png
> +    done
> +    mkdir -p $out/share/icons/hicolor/scalable/apps/
> +    cp $src/resources/images-src/window-icon.svg $out/share/icons/hicolor/scalable/apps/friture.svg

It makes sense, thank you!
