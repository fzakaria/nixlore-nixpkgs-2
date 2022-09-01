From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mepo: gpsdSupport; don't leak user location to mozilla/geoclue without asking
Date: Thu, 01 Sep 2022 20:48:26 +0000
Message-ID: <189345.rc961087595@nixpkgs.nixlore.dev>
In-Reply-To: <189345.patch.f324b84b358f@nixpkgs.nixlore.dev>
References: <189345@nixpkgs.nixlore.dev> <189345.patch.f324b84b358f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189345#discussion_r961087595
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -35,7 +43,22 @@ in stdenv.mkDerivation rec {
> [...]
>      curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
> -  ] ++ menuInputs;
> +  ] ++ menuInputs
> +  ++ lib.optionals geoclueSupport [
> +    geoclue2
> +  ] ++ lib.optionals gpsdSupport [
> +    gpsd
> +  ];

```suggestion
    ++ lib.optional geoclueSupport geoclue2
    ++ lib.optional gpsdSupport gpsd;
```
