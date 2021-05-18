From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clipboard-indicator: 37 -> 38
Date: Tue, 18 May 2021 11:04:16 +0000
Message-ID: <123096.rc634273432@nixpkgs.nixlore.dev>
In-Reply-To: <123096.rc633961819@nixpkgs.nixlore.dev>
References: <123096@nixpkgs.nixlore.dev> <123096.rc633961819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123096#discussion_r634273432
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/clipboard-indicator/default.nix b/pkgs/desktops/gnome/extensions/clipboard-indicator/default.nix
> @@ -1,24 +1,26 @@
> [...]
> -    mkdir -p $out/share/gnome-shell/extensions/${uuid}
> -    cp -r * $out/share/gnome-shell/extensions/${uuid}
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [
> +    gettext
> +    glib
> +  ];

Their build configuration changed.
`gettext` is needed for `msgfmt` and `glib` is needed for `glib-compile-schemas`.

https://github.com/Tudmotu/gnome-shell-extension-clipboard-indicator/blob/fc9eebd1e9f91727892d6b3fa6f9d08078523e89/Makefile
