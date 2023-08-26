From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sat, 26 Aug 2023 22:49:55 +0000
Message-ID: <203433.rc1306573881@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1306573881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    install -D -m0444 debian/changelog $doc/share/doc/media-types/changelog
> +    install -D -m0444 debian/copyright $doc/share/doc/media-types/copyright
> +
> +    # Generate nginx mime-types
> +    mkdir -p  $out/etc/nginx
> +    echo "types {" > $out/etc/nginx/mime.types
> +    cat mime.types | sed -e '/^#.*/d' -e '/^$/d' -e 's/.*/\ \ &;/' -ne '/[^[:space:]][[:space:]]\{1,\}[^[:space:]]/p' >> $out/etc/nginx/mime.types
> +    echo "}" >> $out/etc/nginx/mime.types

Is there no better way to generate this which is more robust and can't break that easily? Maybe we should check this with nginx in the build if possible and not only with a passthru vm test
