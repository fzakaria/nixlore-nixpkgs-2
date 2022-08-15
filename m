From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Mon, 15 Aug 2022 07:28:09 +0000
Message-ID: <180287.rc945482851@nixpkgs.nixlore.dev>
In-Reply-To: <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev> <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#discussion_r945482851
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -4,9 +4,15 @@
>    alsaSupport ? stdenv.hostPlatform.isLinux, alsa-lib,
>    pulseSupport ? stdenv.hostPlatform.isLinux, libpulseaudio,
>    sharedLib ? true,
> -  includeEverything ? true
> +  includeEverything ? true,
> +  waylandSupport

We should default this to either `true` or `false`, otherwise it does not build:

```
$ nix-build https://github.com/NixOS/nixpkgs/archive/a77076fa324fd9d0c08ec0f281401d2e71e239a7.tar.gz -A raylib
error: Function called without required argument "waylandSupport" at /nix/store/i0fszgqkja2ysij8l35fiwhhz4lm5hq4-source/pkgs/development/libraries/raylib/default.nix:8
```
