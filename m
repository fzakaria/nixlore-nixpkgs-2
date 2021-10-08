From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Fri, 08 Oct 2021 00:50:24 +0000
Message-ID: <140682.rc724626610@nixpkgs.nixlore.dev>
In-Reply-To: <140682.rc722865872@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.rc722865872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r724626610
X-GitHub-Login: keysmashes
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

right, ok, that is in fact a bug in copyDesktopItems: #140911

I'm not actually sure how to deal with installing the icon, I've looked at one or two other derivations and they seem to just copy it across by hand into share/icons/hicolor/... – is that sensible, or is there a more idiomatic way of doing it?
