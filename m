From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Thu, 05 Oct 2023 07:34:31 +0000
Message-ID: <258812.rc1346937368@nixpkgs.nixlore.dev>
In-Reply-To: <258812.rc1346578005@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.rc1346578005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1346937368
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -62,14 +62,13 @@
> [...]
>  , libcanberra
>  , xorg
>  , mysofaSupport ? true
>  , libmysofa
>  , tinycompress
> -, ffadoSupport ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
> -, ffado
> +, ffadoSupport ? x11Support && stdenv.buildPlatform.canExecute stdenv.hostPlatform

This is simply disabling ffado support in Pipewire if a build without x11 support is required.
The `ffado` program requires at least `qtbase` and `gtk3` to build:
```
  ffado = libsForQt5.callPackage ../os-specific/linux/ffado {
    inherit (linuxPackages) kernel;
  };
```
