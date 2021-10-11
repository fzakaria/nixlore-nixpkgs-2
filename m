From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Mon, 11 Oct 2021 14:27:26 +0000
Message-ID: <140682.rc726168802@nixpkgs.nixlore.dev>
In-Reply-To: <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r726168802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    wrapProgram $out/bin/hushboard \
> +      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
> +
> +    mkdir -p $out/share/applications
> +    cp snap/gui/hushboard.desktop $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp hushboard/icons/hushboard.svg $out/share/icons/hicolor/scalable/apps
> +    mkdir -p $out/share/icons/hicolor/512x512/apps

```suggestion
    mkdir -p $out/share/applications $out/share/icons/hicolor/{512x512,scalable}/apps
    cp snap/gui/hushboard.desktop $out/share/applications
    cp hushboard/icons/hushboard.svg $out/share/icons/hicolor/scalable/apps
```
