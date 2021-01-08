From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: use system png on aarch
Date: Fri, 08 Jan 2021 08:33:31 +0000
Message-ID: <108748.rc553806958@nixpkgs.nixlore.dev>
In-Reply-To: <108748.rc553741056@nixpkgs.nixlore.dev>
References: <108748@nixpkgs.nixlore.dev> <108748.rc553741056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108748#discussion_r553806958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -71,6 +74,7 @@ in stdenv.mkDerivation rec {
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
>      "-DCMAKE_INSTALL_BINDIR=bin"
>    ]
> +    ++ optionals isAarch [ "-DVTK_USE_SYSTEM_PNG=ON" ]

I think that would be better because Arch is not that well tested in PRs and it would avoid bit rott.
