From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Thu, 01 Dec 2022 05:03:39 +0000
Message-ID: <203433.rc1036694129@nixpkgs.nixlore.dev>
In-Reply-To: <203433.rc1034195379@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.rc1034195379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1036694129
X-GitHub-Login: Izorkin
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

I don't have an variant on how to automate checking. I manually checked nginx configuration and removed duplicates.
