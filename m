From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knxd: init at 0.14.59
Date: Thu, 27 Jul 2023 13:21:12 +0000
Message-ID: <244694.rc1276273656@nixpkgs.nixlore.dev>
In-Reply-To: <244694.rc1275546236@nixpkgs.nixlore.dev>
References: <244694@nixpkgs.nixlore.dev> <244694.rc1275546236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244694#discussion_r1276273656
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/knxd/default.nix b/pkgs/servers/knxd/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchFromGitHub, buildPackages
> +, autoreconfHook, pkg-config, indent, perl
> +, argp-standalone, fmt, libev
> +, withSystemd ? stdenv.isLinux, systemd
> +, withUsb ? stdenv.isLinux, libusb1

It fails on darwin with libusb enabled:
```sh
knxd> checking for libusb-1.0 >= 1.0.9 ... yes
knxd> configure: error: not all needed functions for USB backend available
```
