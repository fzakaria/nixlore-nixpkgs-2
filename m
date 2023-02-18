From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam-small: init
Date: Sat, 18 Feb 2023 15:13:21 +0000
Message-ID: <216972.rc1111048293@nixpkgs.nixlore.dev>
In-Reply-To: <216972.patch.a62d44469793@nixpkgs.nixlore.dev>
References: <216972@nixpkgs.nixlore.dev> <216972.patch.a62d44469793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216972#discussion_r1111048293
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -212,8 +158,48 @@ in buildFHSUserEnv rec {
>      librsvg
>      xorg.libXft
>      libvdpau
> -  ]
> -  ++ steamPackages.steam-runtime-wrapped.overridePkgs
> +  ] ++ lib.optionals (!noGameSpecificLibraries) [

(this check)
