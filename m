From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ckb-next: fix audio by adding libpulseaudio
Date: Sat, 13 Nov 2021 20:12:49 +0000
Message-ID: <143023.rc748761304@nixpkgs.nixlore.dev>
In-Reply-To: <143023.patch.ea305ea01f87@nixpkgs.nixlore.dev>
References: <143023@nixpkgs.nixlore.dev> <143023.patch.ea305ea01f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143023#discussion_r748761304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -1,5 +1,7 @@
> -{ lib, mkDerivation, fetchFromGitHub, substituteAll, udev
> -, pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu }:
> +{ lib, mkDerivation, fetchFromGitHub, substituteAll, udev, stdenv
> +, pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu
> +, enableLibpulseaudio ? stdenv.isLinux, libpulseaudio

```suggestion
, withPulseaudio ? stdenv.isLinux, libpulseaudio
```
