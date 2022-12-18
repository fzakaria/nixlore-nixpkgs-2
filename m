From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 18 Dec 2022 10:46:50 +0000
Message-ID: <203433.rc1051574673@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.6e954eab88ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1051574673
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -D -m0444 mime.types $out/etc/mime.types
> +    install -D -m0444 debian/bug-presubj $out/share/bug/media-types/presubj
> +    install -D -m0444 debian/changelog $out/share/doc/media-types/changelog
> +    install -D -m0444 debian/copyright $out/share/doc/media-types/copyright
> +
> +    # Generate nginx mime-types
> +    mkdir -p  $out/etc/nginx
> +    echo "types {" > $out/etc/nginx/nginx-mime.types

```suggestion
    echo "types {" > $out/etc/nginx/mime.types
```
