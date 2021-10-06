From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Wed, 06 Oct 2021 03:55:52 +0000
Message-ID: <140682.rc722865872@nixpkgs.nixlore.dev>
In-Reply-To: <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r722865872
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  postInstall = ''
> +    # Fix tray icon, see e.g. https://github.com/NixOS/nixpkgs/pull/43421
> +    wrapProgram $out/bin/hushboard \
> +      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
> +
> +    mkdir -p $out/share/applications
> +    cp snap/gui/hushboard.desktop $out/share/applications

```suggestion
    copyDesktopIcons snap/gui/hushboard.desktop
```
Add `copyDesktopIcons` as a input and to nativeBuildInputs
