From: "elatov" <elatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Mon, 09 May 2022 18:31:48 +0000
Message-ID: <171991.rc868305858@nixpkgs.nixlore.dev>
In-Reply-To: <171991.rc868040650@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev> <171991.rc868040650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#discussion_r868305858
X-GitHub-Login: elatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -1,4 +1,18 @@
> -{ stdenv, lib, fetchFromGitHub, cmake, qtbase, wrapQtAppsHook }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, qtbase
> +, wrapQtAppsHook
> +, waylandSupport ? true

removing this:

```
$ head ./pkgs/tools/security/fwbuilder/default.nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, qtbase
, wrapQtAppsHook
, wayland
, wayland-protocols
, qtwayland
}:
```

Makes the build fail:

```
$ nix-build $NIXPKGS -A fwbuilder
error: undefined variable 'waylandSupport' at /data/nixpkgs/pkgs/tools/security/fwbuilder/default.nix:28:31
```

And removing the optional flag also fails:

```
$ head ./pkgs/tools/security/fwbuilder/default.nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, qtbase
, wrapQtAppsHook
, waylandSupport
, wayland
, wayland-protocols
, qtwayland

[elatov@nixos:/data/nixpkgs]$ nix-build $NIXPKGS -A fwbuilder
error: Function called without required argument "waylandSupport" at /data/nixpkgs/pkgs/tools/security/fwbuilder/default.nix
```
