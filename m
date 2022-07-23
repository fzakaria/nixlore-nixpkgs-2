From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sat, 23 Jul 2022 16:32:33 +0000
Message-ID: <182580.rc928141364@nixpkgs.nixlore.dev>
In-Reply-To: <182580.rc928139810@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.rc928139810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r928141364
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
> @@ -30,11 +31,18 @@ mkDerivation rec {
> [...]
>      xorg.libxcb
> +  ] ++ lib.optionals (!useQt6) [
> +    qt5.qtx11extras
> +  ] ++ lib.optionals useQt6 [
> +    qtwayland
>    ];
>  
> +  dontWrapQtApps = true;

I have to add one of them or the build failed. It's a requirement of `qt6Packages`.
