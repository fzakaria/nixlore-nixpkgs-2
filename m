From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Sat, 29 May 2021 19:50:03 +0000
Message-ID: <123126.rc641977695@nixpkgs.nixlore.dev>
In-Reply-To: <123126.rc633158431@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.rc633158431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r641977695
X-GitHub-Login: robwhitaker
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

Well, I removed the null defaults and updated to 3.3.2, but now the tests seem to be failing. Maybe I'm reading it wrong, but:

`pkgs/development/tools/godot/default.nix:1:1 called without required argument 'libudev'`

seems to indicate that it *is* indeed possible for `libudev` to not exist (making the `null` default necessary). Am I reading this right or is it something else?
