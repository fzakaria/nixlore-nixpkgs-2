From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 07:45:14 +0000
Message-ID: <251015.rc1309832088@nixpkgs.nixlore.dev>
In-Reply-To: <251015.r1602089626@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.r1602089626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1309832088
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    for size in 16 24 32 48 64 128; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      convert -resize "$size"x"$size" src/main/resources/Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/quark-goldleaf.png
> +    done;
> +
> +    makeWrapper ${jdk'}/bin/java $out/bin/quark-goldleaf \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \

What is gtk3 doing? My understanding is that this is a JavaFX app.
