From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Tue, 22 Feb 2022 01:51:44 +0000
Message-ID: <157907.rc811517978@nixpkgs.nixlore.dev>
In-Reply-To: <157907.rc798660141@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev> <157907.rc798660141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r811517978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -241,7 +202,14 @@ in buildFHSUserEnv rec {
> [...]
>      libvdpau
> -  ] ++ steamPackages.steam-runtime-wrapped.overridePkgs) ++ extraLibraries pkgs;
> +  ]
> +  ++ steamPackages.steam-runtime-wrapped.overridePkgs
> +  ++ extraLibraries pkgs;
> +
> +  extraLdConf = let
> +    paths = map (x: "/steamrt/${steam-runtime-wrapped.arch}/" + x) steam-runtime-wrapped.libs

it's coming from the original `steamPackages.steam` package IIRC
