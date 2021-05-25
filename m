From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Tue, 25 May 2021 15:47:00 +0000
Message-ID: <123126.rc638925346@nixpkgs.nixlore.dev>
In-Reply-To: <123126.rc633158431@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.rc633158431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r638925346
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

> When it comes to boolean flags, is there a preference between defaulting to false (opt-in) or defaulting to true (opt-out)? I'd probably go for the former, but is there a preferred approach within nixpkgs?

I think we should keep the current behaviour, which should be defaulting to true I believe.
