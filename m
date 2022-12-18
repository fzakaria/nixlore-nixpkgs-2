From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 18 Dec 2022 10:47:23 +0000
Message-ID: <203433.rc1051574737@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1051574737
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -D -m0444 debian/changelog $out/share/doc/media-types/changelog
> +    install -D -m0444 debian/copyright $out/share/doc/media-types/copyright
> +
> +    # Generate nginx mime-types
> +    mkdir -p  $out/etc/nginx
> +    echo "types {" > $out/etc/nginx/nginx-mime.types
> +    cat mime.types | sed -e '/^#.*/d' -e '/^$/d' -e 's/.*/\ \ &;/' -ne '/[^[:space:]][[:space:]]\{1,\}[^[:space:]]/p' >> $out/etc/nginx/nginx-mime.types
> +    echo "}" >> $out/etc/nginx/nginx-mime.types

You could probably reuse `mailcap`'s [`generate-nginx-mimetypes.sh`](https://pagure.io/mailcap/blob/master/f/generate-nginx-mimetypes.sh) script for this.
