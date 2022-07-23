From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 13:26:23 +0000
Message-ID: <182218.rc928123584@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928123584
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -0,0 +1,64 @@
> +{ lib, stdenv, fetchzip, libusb, glibc, libGL, xorg, qtx11extras, wrapQtAppsHook, autoPatchelfHook,
> +libX11, libXtst, libXi, libXrandr, libXinerama, ... }:

The `...` at the end isn't required, packages should never need that.

This is just a style comment, but I personally prefer to have it formatted as follows:
```nix
{ lib
, stdenv
, morePackages
}:
```
This makes the diff way easier to read if dependencies ever change. Also just looks a bit cleaner IMO.
