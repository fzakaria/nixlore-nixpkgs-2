From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: fix missing pixbuf module
Date: Mon, 08 Feb 2021 19:14:14 +0000
Message-ID: <112325.rc572301761@nixpkgs.nixlore.dev>
In-Reply-To: <112325.patch.bcc27ecc8b1d@nixpkgs.nixlore.dev>
References: <112325@nixpkgs.nixlore.dev> <112325.patch.bcc27ecc8b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112325#discussion_r572301761
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnomecast/default.nix b/pkgs/applications/video/gnomecast/default.nix
> @@ -17,7 +17,10 @@ buildPythonApplication rec {
>    ];
>  
>    preFixup = ''
> -    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ ffmpeg_3 ]})
> +    gappsWrapperArgs+=( \
> +      --set GDK_PIXBUF_MODULE_FILE ${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \

The `wrapGAppsHook` should do this automatically. The reason this does not work here is that `buildPythonApplication` sets `strictDeps = true` which does not work very well with setup hooks. I would suggest using `strictDeps = false`: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
