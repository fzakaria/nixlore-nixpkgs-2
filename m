From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: Fix application icon path.
Date: Tue, 19 Jul 2022 20:18:54 +0000
Message-ID: <182111.rc924921045@nixpkgs.nixlore.dev>
In-Reply-To: <182111.patch.253d5e4bd65a@nixpkgs.nixlore.dev>
References: <182111@nixpkgs.nixlore.dev> <182111.patch.253d5e4bd65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182111#discussion_r924921045
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -156,6 +156,11 @@ let
>        makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
>        runHook postInstall
>      '';
> +
> +    postInstall = ''
> +      substituteInPlace $out/share/applications/teams.desktop \
> +        --replace "Icon=teams" "Icon=$out/share/pixmaps/teams.png"

Could/should this be in `installPhase` just so that it'd be slightly more convenient to customize `postInstall` in an overlay?
