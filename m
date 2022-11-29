From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Tue, 29 Nov 2022 00:55:34 +0000
Message-ID: <203433.rc1034195379@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1034195379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mkdir -p  $out/etc/nginx
> +    echo "types {" > $out/etc/nginx/nginx-mime.types
> +    cat $out/etc/mime.types | sed -e '/^#.*/d' -e '/^$/d' -e 's/.*/\ \ &;/' -ne '/[^[:space:]][[:space:]]\{1,\}[^[:space:]]/p' >> $out/etc/nginx/nginx-mime.types
> +    echo "}" >> $out/etc/nginx/nginx-mime.types
> +
> +    # Remove duplicate mime-types extensions
> +    sed -i $out/etc/nginx/nginx-mime.types \
> +      -e 's/application\/x-maker\t\t\t\tfrm maker frame fm fb book fbdoc/application\/x-maker\t\t\t\tmaker frame fb book fbdoc/g' \

We should generalize this to be update proof.
