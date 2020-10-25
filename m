From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pc-ble-driver: disable for <3.6
Date: Sun, 25 Oct 2020 13:17:31 +0000
Message-ID: <101629.rc511596155@nixpkgs.nixlore.dev>
In-Reply-To: <101629.r516358261@nixpkgs.nixlore.dev>
References: <101629@nixpkgs.nixlore.dev> <101629.r516358261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101629#discussion_r511596155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pc-ble-driver/default.nix b/pkgs/development/libraries/pc-ble-driver/default.nix
> @@ -1,8 +1,9 @@
> -{ stdenv, fetchFromGitHub, git, cmake, catch2, asio, udev, IOKit }:
> +{ stdenv, fetchFromGitHub, pythonOlder, git, cmake, catch2, asio, udev, IOKit }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pc-ble-driver";
>    version = "4.1.1";
> +  disabled = pythonOlder "3.6";

```suggestion
{ stdenv, fetchFromGitHub, pythonPackages, git, cmake, catch2, asio, udev, IOKit }:

stdenv.mkDerivation rec {
  pname = "pc-ble-driver";
  version = "4.1.1";
  disabled = pythonPackages.pythonOlder "3.6";
```
