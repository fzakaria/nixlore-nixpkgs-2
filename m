From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fix application icon path
Date: Tue, 18 Apr 2023 19:41:32 +0000
Message-ID: <226903.rc1170494178@nixpkgs.nixlore.dev>
In-Reply-To: <226903.patch.13a57060921a@nixpkgs.nixlore.dev>
References: <226903@nixpkgs.nixlore.dev> <226903.patch.13a57060921a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226903#discussion_r1170494178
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

This would break theming support, a better option would be to link the icon into the default hicolor icon theme.

Like this, for example: 
`ln -s $out/share/pixmaps/teams.png $out/share/icons/hicolor/512x512/apps/teams.png`
