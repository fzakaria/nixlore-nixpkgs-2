From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:56:31 +0000
Message-ID: <141883.rc731592110@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.50e94b9f2fa1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.50e94b9f2fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731592110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg/default.nix b/pkgs/development/libraries/openvg/default.nix
> @@ -56,4 +60,45 @@ rec {
> [...]
> +      sed -i 's|typedef float GLdouble;|typedef double GLdouble;|' glu/include/glu.h
> +      sed -i -E 's,(^|[^a-zA-Z])float ([a-zA-Z0-9]+\[(4|16)\]),\1GLdouble \2,' glu/libutil/project.c
> +      sed -i -E 's,GLclampd (nearVal|farVal),GLdouble \1,g' glu/libutil/project.c
> +    '';
> +
> +    preConfigure = ''
> +      cd projects/MonkVG-autotools
> +      autoreconf -vfi

This can be removed with autoreconfHook
