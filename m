From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: use system png on aarch
Date: Fri, 08 Jan 2021 04:53:50 +0000
Message-ID: <108748.rc553741056@nixpkgs.nixlore.dev>
In-Reply-To: <108748.patch.26dedb839881@nixpkgs.nixlore.dev>
References: <108748@nixpkgs.nixlore.dev> <108748.patch.26dedb839881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108748#discussion_r553741056
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -71,6 +74,7 @@ in stdenv.mkDerivation rec {
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
>      "-DCMAKE_INSTALL_BINDIR=bin"
>    ]
> +    ++ optionals isAarch [ "-DVTK_USE_SYSTEM_PNG=ON" ]

Do we really just want to do this unconditionally like TIFF is being done?
