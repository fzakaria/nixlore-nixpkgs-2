From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 06 Sep 2021 08:28:28 +0000
Message-ID: <136231.rc702706872@nixpkgs.nixlore.dev>
In-Reply-To: <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r702706872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -95,11 +106,13 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> -    mv $GDK_PIXBUF/loaders.cache $GDK_PIXBUF/loaders.cache.tmp
> -    cat ${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache.tmp > $GDK_PIXBUF/loaders.cache
> -    rm $GDK_PIXBUF/loaders.cache.tmp
> +    # Not generated when cross-compiling.
> +    if [ -e "$GDK_PIXBUF/loaders.cache" ]; then
> +        # Merge gdkpixbuf and librsvg loaders
> +        cat ${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp

```suggestion
        cat ${lib.degLib gdk-pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
```
