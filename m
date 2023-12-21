From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Thu, 21 Dec 2023 16:41:36 +0000
Message-ID: <231252.rc1434291531@nixpkgs.nixlore.dev>
In-Reply-To: <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1434291531
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1405,6 +1405,7 @@ mapAliases ({
>    qt515 = qt5;  # Added 2022-11-24
>    qt5ct = libsForQt5.qt5ct; # Added 2021-12-27
>    qtcurve = libsForQt5.qtcurve; # Added 2020-11-07
> +  qtile-unwrapped = python3.pkgs.qtile; # Added 2023-05-12

The qtile module should also have been updated to use the unaliased name here, since now the option fails to eval when `pkgs` has aliases turned off: https://github.com/NixOS/nixpkgs/blob/59a6f908b551fadab11d7fb966475b8b6e5d0e58/nixos/modules/services/x11/window-managers/qtile.nix#L14
