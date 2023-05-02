From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fix application icon path
Date: Tue, 02 May 2023 17:21:23 +0000
Message-ID: <226903.rc1182835880@nixpkgs.nixlore.dev>
In-Reply-To: <226903.rc1170494178@nixpkgs.nixlore.dev>
References: <226903@nixpkgs.nixlore.dev> <226903.rc1170494178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226903#discussion_r1182835880
X-GitHub-Login: liff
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

Moved the icon to the hicolor path.
