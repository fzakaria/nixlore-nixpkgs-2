From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 11:58:53 +0000
Message-ID: <181863.rc923291462@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041716753@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041716753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923291462
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
> +      --add-flags "-configuration \$HOME/.eclipse/''${productId}_$productVersion/configuration"
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/* $out/share/applications
> +    mkdir -p $out/share/pixmaps
> +    mv $out/icon.xpm $out/share/pixmaps/rcptt.xpm
> +    # ensure eclipse.ini does not try to use a justj jvm, as those aren't compatible with nix
> +    ${perl}/bin/perl -i -p0e 's|-vm\nplugins/org.eclipse.justj.*/jre/bin\n||' $out/rcptt.ini

This can be done with `sed` which is included in `stdenv`.
