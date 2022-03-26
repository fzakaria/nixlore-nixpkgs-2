From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unigine-superposition: init at 1.1
Date: Sat, 26 Mar 2022 10:32:27 +0000
Message-ID: <163820.rc835748822@nixpkgs.nixlore.dev>
In-Reply-To: <163820.patch.a9c0d8744dfc@nixpkgs.nixlore.dev>
References: <163820@nixpkgs.nixlore.dev> <163820.patch.a9c0d8744dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163820#discussion_r835748822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor $out/share/applications
> +    # create .desktop file
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications
> +    # install Superposition.desktop and icon
> +    cp ${superposition}/lib/unigine/superposition/Superposition.png $out/share/icons/
> +    for RES in 16 24 32 48 64 128 256; do
> +        mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
> +        cp ${superposition}/lib/unigine/superposition/icons/superposition_icon_$RES.png $out/share/icons/hicolor/"$RES"x"$RES"/apps/Superposition.png

```suggestion
      mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
      cp ${superposition}/lib/unigine/superposition/icons/superposition_icon_$RES.png $out/share/icons/hicolor/"$RES"x"$RES"/apps/Superposition.png
```
