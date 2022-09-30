From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Fri, 30 Sep 2022 01:12:04 +0000
Message-ID: <152312.rc984130281@nixpkgs.nixlore.dev>
In-Reply-To: <152312.rc982911510@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.rc982911510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r984130281
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # So we replace it with a wrapped executable.
> +  postPatch = ''
> +    substituteInPlace webp-pixbuf.thumbnailer.in --replace @bindir@/gdk-pixbuf-thumbnailer $out/bin/webp-thumbnailer
> +  '';
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    makeWrapper \
> +      ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer \

Are you sure about this? I think makeWrapper takes absolute paths.
I get this message with the change:
```
Builder called die: Cannot wrap 'gdk-pixbuf-thumbnailer' because it is not an executable file
```
