From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 18 Dec 2022 11:50:36 +0000
Message-ID: <203433.rc1051585963@nixpkgs.nixlore.dev>
In-Reply-To: <203433.rc1051574754@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.rc1051574754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1051585963
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p  $out/etc/nginx
> +    echo "types {" > $out/etc/nginx/nginx-mime.types
> +    cat mime.types | sed -e '/^#.*/d' -e '/^$/d' -e 's/.*/\ \ &;/' -ne '/[^[:space:]][[:space:]]\{1,\}[^[:space:]]/p' >> $out/etc/nginx/nginx-mime.types
> +    echo "}" >> $out/etc/nginx/nginx-mime.types
> +
> +    # Remove duplicate mime-types extensions
> +    pushd $out
> +    patch -p1 < ${./nginx-fix-duplicates.patch}

I think the patch is better, but hardcoding all these changes in nixpkgs is what feels ugly. Would upstream not accept this deduplication?
