From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Sun, 17 Jul 2022 18:47:46 +0000
Message-ID: <181863.rc922881161@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041171413@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041171413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r922881161
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +# Build the elexis-congo app via mvn -V clean verify -f elexis-congo/pom.xml
> +# nix-build Elexis_Congo.nix
> +# start one of the binaries under result/bin/
> +#
> +{ lib, pkgs, stdenv, bundlerEnv, ruby, makeWrapper, makeDesktopItem
> +, gnome, git, gtk3, jdk11, fontconfig, freetype, glib
> +, gsettings-desktop-schemas, webkitgtk, docutils, perl, xorg, zlib
> +, libXrender, libsecret, unzip, rsync, fetchzip, ... }:

```suggestion
{ lib, pkgs, stdenv, bundlerEnv, ruby, makeWrapper, makeDesktopItem
, gnome, git, gtk3, jdk, fontconfig, freetype, glib
, gsettings-desktop-schemas, webkitgtk, docutils, perl, xorg, zlib
, libXrender, libsecret, unzip, rsync, fetchzip }:
```
There's no need to include `...` and `jdk` should be overridden in `all-packages.nix`.

Another suggestion would be to state inputs line-by-line like so:
```
{ lib
, sdtenv
, fetchGitHub
, ... # etc
```
