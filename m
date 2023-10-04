From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 04 Oct 2023 23:32:16 +0000
Message-ID: <258812.rc1346588295@nixpkgs.nixlore.dev>
In-Reply-To: <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1346588295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -71,7 +72,7 @@ with lib;
>        qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
>        qrencode = super.qrencode.overrideAttrs (_: { doCheck = false; });
>        qt5 = super.qt5.overrideScope (const (super': {
> -        qtbase = super'.qtbase.override { withGtk3 = false; };
> +        qtbase = super'.qtbase.override { withGtk3 = false; withQttranslation = false; };

TBH I am not sure if this is correct for all cases and right now qt5.qtbase does not build.
