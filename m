From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Thu, 15 Apr 2021 17:43:02 +0000
Message-ID: <119454.rc614271437@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc613591314@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc613591314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r614271437
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -1,82 +1,109 @@
> [...]
>      install -v -D -m644 README $out/share/doc/mikutter/README
>      install -v -D -m644 LICENSE $out/share/doc/mikutter/LICENSE
> -    rm -v README LICENSE
> +    desktop-file-install --dir $out/share/applications \
> +      --set-key Exec --set-value $out/bin/mikutter \
> +      --set-key Icon --set-value $out/opt/mikutter/core/skin/data/icon.png \
> +      deployment/appimage/mikutter.desktop
> +    rm -rv README LICENSE deployment

Fixed.
