From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdfview: 2.14 -> 3.1.2
Date: Wed, 17 Feb 2021 00:24:52 +0000
Message-ID: <113349.rc577232342@nixpkgs.nixlore.dev>
In-Reply-To: <113349.patch.4c1f3b87b89a@nixpkgs.nixlore.dev>
References: <113349@nixpkgs.nixlore.dev> <113349.patch.4c1f3b87b89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113349#discussion_r577232342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
> @@ -1,39 +1,50 @@
> [...]
> +    mkdir -p $out/bin $out/lib
> +    cp -a build/dist/HDFView/bin/HDFView $out/bin/
> +    cp -a build/dist/HDFView/lib/app $out/lib/
> +    ln -s ${jdk}/lib/openjdk $out/lib/runtime
> +
> +    mkdir -p $out/share/applications $out/share/icons/hicolor/32x32/apps
> +    cp src/HDFView.png $out/share/icons/hicolor/32x32/apps/
> +    cp $desktopItem/share/applications/* $out/share/applications/

This could be replaced with copyDesktopItems.
