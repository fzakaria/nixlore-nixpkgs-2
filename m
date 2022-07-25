From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 3.5.1 -> 4.0.2
Date: Mon, 25 Jul 2022 12:05:19 +0000
Message-ID: <181628.rc928806784@nixpkgs.nixlore.dev>
In-Reply-To: <181628.rc922469944@nixpkgs.nixlore.dev>
References: <181628@nixpkgs.nixlore.dev> <181628.rc922469944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181628#discussion_r928806784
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

Me neither, but I think that it didn't work (complaining about not finding some schemas) without this when I originally packaged it.
