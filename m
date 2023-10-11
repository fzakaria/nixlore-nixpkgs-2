From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 11 Oct 2023 21:51:21 +0000
Message-ID: <258812.rc1355820292@nixpkgs.nixlore.dev>
In-Reply-To: <258812.patch.b59ddb30f46b@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.patch.b59ddb30f46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1355820292
X-GitHub-Login: SuperSandro2000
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

```suggestion
, ffadoSupport ? x11Support && stdenv.buildPlatform.canExecute stdenv.hostPlatform
, ffado
```
lets keep this like this, the package should be near the option
