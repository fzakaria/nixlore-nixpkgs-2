From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 3.5.1 -> 4.0.2
Date: Mon, 25 Jul 2022 12:07:17 +0000
Message-ID: <181628.rc928808765@nixpkgs.nixlore.dev>
In-Reply-To: <181628.rc922469944@nixpkgs.nixlore.dev>
References: <181628@nixpkgs.nixlore.dev> <181628.rc922469944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181628#discussion_r928808765
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -1,53 +1,90 @@
> [...]
> -    cp -r caffeine/assets/icons $out/share/icons
> +    cp -r caffeine/assets/icons $out/share/
> +
>      # autostart file
> -    cp -r $out/lib/python*/site-packages/etc $out/etc/
> +    ln -s $out/${python3.sitePackages}/etc $out/etc
> +
>      glib-compile-schemas --strict $out/share/glib-2.0/schemas

Just tested it and this is still the case, without this line, I get the following error (and the program crashes):
```
(.caffeine-wrapped:105816): GLib-GIO-ERROR **: 14:06:20.475: Settings schema 'net.launchpad.caffeine' is not installed
```
