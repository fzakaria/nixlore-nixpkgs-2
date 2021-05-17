From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Mon, 17 May 2021 23:50:15 +0000
Message-ID: <123126.rc633936566@nixpkgs.nixlore.dev>
In-Reply-To: <123126.rc633158431@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.rc633158431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r633936566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,27 +1,28 @@
> -{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libX11, libXcursor
> -, libXinerama, libXrandr, libXrender, libpulseaudio ? null
> +{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libudev ? null, libX11
> +, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio ? null
>  , libXi ? null, libXext, libXfixes, freetype, openssl
>  , alsaLib, libGLU, zlib, yasm ? null }:

> Why is that? Am I right in assuming it is because the top level call to callPackage should always fill those dependencies in, so they should never be null?

Yes, they can only be null when you overwrite them to null.

> In the case of libudev and yasm, these packages should be optional to the build. Is there a common convention for handling this sort of thing?

It would be easier to discover if there was a boolean flag like enableUdev or withUdev.
