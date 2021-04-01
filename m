From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: add readline, fix man build, refactor fetch
Date: Thu, 01 Apr 2021 17:39:21 +0000
Message-ID: <118256.rc605834057@nixpkgs.nixlore.dev>
In-Reply-To: <118256.patch.402f6ee0963e@nixpkgs.nixlore.dev>
References: <118256@nixpkgs.nixlore.dev> <118256.patch.402f6ee0963e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118256#discussion_r605834057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/fvwm/default.nix b/pkgs/applications/window-managers/fvwm/default.nix
> @@ -1,28 +1,46 @@
> -{ gestures ? false
> -, lib, stdenv, fetchurl, pkg-config
> -, cairo, fontconfig, freetype, libXft, libXcursor, libXinerama
> -, libXpm, libXt, librsvg, libpng, fribidi, perl
> -, libstroke ? null
> -}:
> +{ autoconf, automake, gestures ? false, lib, stdenv, fetchFromGitHub, pkg-config

```suggestion
{ autoconf, automake, enableGestures ? false, lib, stdenv, fetchFromGitHub, pkg-config
```

that prevents this from breaking when there is a gestures package.
