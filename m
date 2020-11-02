From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gdk-pixbuf support avif
Date: Mon, 02 Nov 2020 14:51:27 +0000
Message-ID: <102189.rc516024323@nixpkgs.nixlore.dev>
In-Reply-To: <102189.patch.1cb61c654a74@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev> <102189.patch.1cb61c654a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189#discussion_r516024323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -35,13 +39,21 @@ stdenv.mkDerivation rec {
> [...]
>      libpng
>      libjpeg
>      dav1d
>    ];
>  
> +  postInstall = ''
> +    mkdir -p ${placeholder "gdkPixbufLoader"}/share/thumbnailers
> +    cat ${./thumbnailer} | sed "s|@bindir@|${gdk-pixbuf}/bin|g" > ${placeholder "gdkPixbufLoader"}/share/thumbnailers/libavif.thumbnailer

You should be able to use

```suggestion
    substitute "${./thumbnailer}" "${placeholder "gdkPixbufLoader"}/share/thumbnailers/libavif.thumbnailer" --subst-var-by bindir "${gdk-pixbuf}/bin"
```
