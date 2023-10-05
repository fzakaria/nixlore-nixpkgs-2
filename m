From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Thu, 05 Oct 2023 07:44:43 +0000
Message-ID: <258812.rc1346951321@nixpkgs.nixlore.dev>
In-Reply-To: <258812.rc1346588295@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.rc1346588295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1346951321
X-GitHub-Login: Izorkin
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

At least with these changes my system updated normally.
