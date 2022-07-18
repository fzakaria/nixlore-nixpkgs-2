From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 11:55:32 +0000
Message-ID: <181863.rc923287170@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041716753@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041716753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923287170
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    chmod +w $out/rcptt
> +    patchelf --set-interpreter $interpreter $out/rcptt # [ -f $libCairo ]
> +    patchelf --set-rpath ${lib.makeLibraryPath [freetype fontconfig libX11 libXrender zlib glib-networking webkitgtk]} $out/rcptt
> +    productId=${pname}
> +    productVersion=${version}
> +    makeWrapper $out/rcptt $out/bin/rcptt \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [glib gtk4 libX11 libXext libXi libXrender libXtst libsecret webkitgtk zlib]} \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \

This variable is evaluated instantly to an empty string.
