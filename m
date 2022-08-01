From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: init at 1.19.0.0
Date: Mon, 01 Aug 2022 14:51:28 +0000
Message-ID: <184413.rc934620879@nixpkgs.nixlore.dev>
In-Reply-To: <184413.r1057425834@nixpkgs.nixlore.dev>
References: <184413@nixpkgs.nixlore.dev> <184413.r1057425834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184413#discussion_r934620879
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scarab/default.nix b/pkgs/games/scarab/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    graphicsmagick
> +    wrapGAppsHook
> +    gtk3
> +  ];
> +
> +  postFixup = ''
> +    # Icon for .desktop
> +    install -d -m755 $out/share/icons/hicolor/256x256/apps/

Shouldn't this be an `mkdir -p` instead? The icon probably doesn't need these permissions.
