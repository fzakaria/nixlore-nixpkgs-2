From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fix application icon path
Date: Tue, 02 May 2023 19:03:02 +0000
Message-ID: <226903.rc1182941413@nixpkgs.nixlore.dev>
In-Reply-To: <226903.rc1170494178@nixpkgs.nixlore.dev>
References: <226903@nixpkgs.nixlore.dev> <226903.rc1170494178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226903#discussion_r1182941413
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -103,7 +103,8 @@ let
>        mv share $out/share
>  
>        substituteInPlace $out/share/applications/teams.desktop \
> -        --replace /usr/bin/ ""
> +        --replace /usr/bin/ "" \
> +        --replace "Icon=teams" "Icon=$out/share/pixmaps/teams.png"

Moving the icon into hicolor is so that it can be detected by `Icon=teams` as the default icon, so this line `--replace "Icon=teams" "Icon=$out/share/icons/hicolor/512x512/apps/teams.png"` is no longer needed and would in fact hinder the theming of the icon.
