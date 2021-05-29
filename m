From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Sat, 29 May 2021 20:03:39 +0000
Message-ID: <123126.rc641978994@nixpkgs.nixlore.dev>
In-Reply-To: <123126.rc633158431@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.rc633158431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r641978994
X-GitHub-Login: 90-008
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

Then we can default `withUdev` to `false`. From what I see in the latest commit, `libudev` is always put in `buildInputs`, this should be done like `buildInputs = [ ... ] ++ (lib.optional options.withUdev libudev)`, so that it's not needed if `withUdev` is false. Same could be done for other options too.
