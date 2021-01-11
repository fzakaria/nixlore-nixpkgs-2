From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Mon, 11 Jan 2021 09:57:48 +0000
Message-ID: <104920.rc554931372@nixpkgs.nixlore.dev>
In-Reply-To: <104920.rc554562204@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.rc554562204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r554931372
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,24 +1,26 @@
>  { stdenv, fetchurl, cmake, pkgconfig, glib, libX11, libXext, libXinerama, libXrandr
> -, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null }:
> +, python3, xdotool, xorg, xterm, runtimeShell
> +, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null

From what I see in nixpkgs, optional dependencies (enabled with withX, enableX, Xsupport, etc) are defaulted to null to avoid throwing an error and an assertion is added. See [pkgs/applications/video/mplayer/default.nix](https://github.com/NixOS/nixpkgs/blob/4b610d814e09857c974ac2f65374a5baba0902ff/pkgs/applications/video/mplayer/default.nix) for instance. Unless this has changed recently?
