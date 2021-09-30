From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: fix desktop item
Date: Thu, 30 Sep 2021 14:57:20 +0000
Message-ID: <137096.rc719493919@nixpkgs.nixlore.dev>
In-Reply-To: <137096.rc719345365@nixpkgs.nixlore.dev>
References: <137096@nixpkgs.nixlore.dev> <137096.rc719345365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137096#discussion_r719493919
X-GitHub-Login: SuperSandro2000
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

You only need one command to set the permission, create directories, install files.
